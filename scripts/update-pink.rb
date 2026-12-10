require "digest"
require "tmpdir"
require "uri"

module PinkUpdater
  class Error < StandardError; end

  CASK = File.expand_path("../Casks/pink.rb", __dir__)
  API = "https://pink.sud.tech/api/download?os=darwin&arch=arm64".freeze
  VERSION_PATTERN = /^  version "(\d+(?:\.\d+)+,\d+)"$/
  CHECKSUM_PATTERN = /^  sha256 "[0-9a-f]{64}"$/

  module_function

  def request(url, destination, headers: false)
    options = headers ? ["--head"] : ["--location"]
    success = system("curl", "--fail", "--silent", "--show-error", *options,
                     "--connect-timeout", "30", "--max-time", "600",
                     "--proto", "=https", "--proto-redir", "=https",
                     "--output", destination, url)
    raise Error, "Official download request failed" unless success
  end

  def metadata(headers)
    locations = headers.scan(/^location:[ \t]*(\S+)[ \t]*\r?$/i).flatten
    raise Error, "Expected one download redirect" unless locations.length == 1

    url = locations.first
    uri = URI.parse(url)
    match = uri.path.match(%r{\A/restricted-assets/pink/PinK-darwin-arm64-(\d+)-(\d+(?:\.\d+)+)\.dmg\z})
    unless uri.scheme == "https" && uri.host == "download.sudden.ltd" && uri.port == 443 &&
           uri.userinfo.nil? && uri.fragment.nil? && match
      raise Error, "Unexpected official download URL"
    end

    { version: "#{match[2]},#{match[1]}", url: url }
  rescue URI::InvalidURIError
    raise Error, "Invalid download redirect"
  end

  def version_numbers(version)
    version.split(/[.,]/).map(&:to_i)
  end

  def checksum(path)
    raise Error, "Download is too small to be a DMG" if File.size(path) < 1024 * 1024

    signature = File.open(path, "rb") do |file|
      file.seek(-512, IO::SEEK_END)
      file.read(4)
    end
    raise Error, "Invalid DMG trailer" unless signature == "koly"

    Digest::SHA256.file(path).hexdigest
  end

  def run(cask_path: CASK, requester: method(:request), output: $stdout)
    original = File.read(cask_path)
    versions = original.scan(VERSION_PATTERN)
    raise Error, "Cannot find unique cask version" unless versions.length == 1
    raise Error, "Cannot find unique cask checksum" unless original.scan(CHECKSUM_PATTERN).length == 1

    current = versions.first.first
    Dir.mktmpdir("pink-") do |directory|
      headers_path = File.join(directory, "headers")
      requester.call(API, headers_path, headers: true)
      release = metadata(File.read(headers_path))
      version = release.fetch(:version)
      unless (version_numbers(version) <=> version_numbers(current)) == 1
        output.puts "PinK #{current} is already current (upstream #{version})"
        return false
      end

      # 下载刚才解析的具体版本，避免再次请求 latest 时切换到其他版本。
      installer = File.join(directory, "PinK.dmg")
      requester.call(release.fetch(:url), installer)
      sha = checksum(installer)
      updated = original.sub(VERSION_PATTERN, "  version \"#{version}\"")
      updated = updated.sub(CHECKSUM_PATTERN, "  sha256 \"#{sha}\"")
      raise Error, "Cask changed during update" unless File.read(cask_path) == original

      File.write(cask_path, updated)
      output.puts "Updated PinK to #{version}"
      true
    end
  end
end

if $PROGRAM_NAME == __FILE__
  begin
    PinkUpdater.run
  rescue StandardError => error
    abort "PinK update failed: #{error.message}"
  end
end
