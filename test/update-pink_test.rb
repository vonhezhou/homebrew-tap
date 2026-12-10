require "minitest/autorun"
require "stringio"
require_relative "../scripts/update-pink"

class PinkUpdaterTest < Minitest::Test
  def setup
    @directory = Dir.mktmpdir("pink-test-")
    @cask = File.join(@directory, "pink.rb")
    @original = "cask \"pink\" do\n  version \"0.0.2.3,2612021901\"\n  sha256 \"#{'a' * 64}\"\nend\n"
    File.write(@cask, @original)
    @url = "https://download.sudden.ltd/restricted-assets/pink/PinK-darwin-arm64-2612101901-0.0.2.4.dmg?sudsign=temporary"
    @headers = "HTTP/2 302\r\nlocation: #{@url}\r\n\r\n"
    @archive = "\0" * (1024 * 1024 - 512) + "koly" + "\0" * 508
    @calls = []
  end

  def teardown
    FileUtils.remove_entry(@directory)
  end

  def request(url, destination, headers: false)
    @calls << [url, headers]
    raise PinkUpdater::Error, "Download failed" if !headers && @archive == :failure

    File.binwrite(destination, headers ? @headers : @archive)
  end

  def run_update
    PinkUpdater.run(cask_path: @cask, requester: method(:request), output: StringIO.new)
  end

  def assert_rejected
    assert_raises(PinkUpdater::Error) { run_update }
    assert_equal @original, File.read(@cask)
  end

  def test_updates_version_and_checksum_using_the_resolved_signed_url
    assert_equal true, run_update
    expected = @original.sub("0.0.2.3,2612021901", "0.0.2.4,2612101901")
                        .sub("a" * 64, Digest::SHA256.hexdigest(@archive))
    assert_equal expected, File.read(@cask)
    assert_equal [[PinkUpdater::API, true], [@url, false]], @calls
    refute_includes File.read(@cask), "sudsign"
  end

  def test_same_or_older_version_does_not_download_or_modify_cask
    %w[0.0.2.3,2612021901 0.0.2.2,2612999999].each do |version|
      app, build = version.split(",")
      @headers = "Location: https://download.sudden.ltd/restricted-assets/pink/PinK-darwin-arm64-#{build}-#{app}.dmg\r\n"
      @calls.clear
      assert_equal false, run_update
      assert_equal @original, File.read(@cask)
      assert_equal [[PinkUpdater::API, true]], @calls
    end
  end

  def test_build_only_update_compares_numbers_numerically
    @original = @original.sub("2612021901", "99")
    File.write(@cask, @original)
    @headers = @headers.sub("2612101901-0.0.2.4", "100-0.0.2.3")
    assert_equal true, run_update
    assert_includes File.read(@cask), 'version "0.0.2.3,100"'
  end

  def test_rejects_json_error_response_without_a_redirect
    @headers = "HTTP/2 200\r\nContent-Type: application/json\r\n\r\n"
    assert_rejected
    assert_equal 1, @calls.length
  end

  def test_rejects_unexpected_download_origin_architecture_and_filename
    [@url.sub("https:", "http:"), @url.sub("download.sudden.ltd", "example.com"),
     @url.sub("arm64", "x64"), @url.sub("2612101901-0.0.2.4", "latest"),
     @url.sub("download.sudden.ltd", "user@download.sudden.ltd")].each do |url|
      @headers = "Location: #{url}\r\n"
      assert_rejected
    end
  end

  def test_rejects_ambiguous_redirects
    @headers += "Location: #{@url}\r\n"
    assert_rejected
  end

  def test_download_failure_keeps_cask_unchanged
    @archive = :failure
    assert_rejected
  end

  def test_rejects_error_page_instead_of_dmg
    ["<html>error</html>", "<html>error</html>".ljust(1024 * 1024, " ")].each do |archive|
      @archive = archive
      assert_rejected
    end
  end

  def test_invalid_cask_stops_before_network_requests
    [@original.sub(/  sha256[^\n]+\n/, ""), @original + "  version \"0.0.2.3,1\"\n"].each do |content|
      File.write(@cask, content)
      assert_raises(PinkUpdater::Error) { run_update }
      assert_equal content, File.read(@cask)
      assert_empty @calls
    end
  end
end
