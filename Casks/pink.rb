cask "pink" do
  version "0.0.2.4,2612162356"
  sha256 "83cb4a0512fa05a87a80337776e6540f8c0f91aaba6f00f3fe1a94b3ac7bd268"

  # 官网生成短期签名地址，使用稳定入口获取安装包。
  url "https://pink.sud.tech/api/download?os=darwin&arch=arm64"
  name "PinK"
  desc "AI-powered game creation platform"
  homepage "https://pink.sud.tech/"

  livecheck do
    url :url
    regex(/PinK-darwin-arm64-(\d+)-(\d+(?:\.\d+)+)\.dmg/i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      "#{match[2]},#{match[1]}" if match
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey
  container type: :dmg

  app "PinK.app"

  zap trash: [
    "~/Library/Application Support/PinK",
    "~/Library/Caches/global.sud.pink",
    "~/Library/Preferences/global.sud.pink.plist",
    "~/Library/Saved Application State/global.sud.pink.savedState",
  ]
end
