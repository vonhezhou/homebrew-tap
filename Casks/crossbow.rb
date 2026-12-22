cask "crossbow" do
  version "0.16.2"
  sha256 "d599f506f87334f8778eef3972993ec8e55df23c9942763cb453af92fc6cfa05"

  url "https://github.com/Richard-Zhang1019/Crossbow/releases/download/v#{version}/Crossbow_#{version}_aarch64.dmg"
  name "Crossbow"
  desc "Proxy client powered by Mihomo"
  homepage "https://github.com/Richard-Zhang1019/Crossbow"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64

  app "Crossbow.app"

  zap trash: [
    "~/Library/Caches/com.richard.crossbow",
    "~/Library/Preferences/com.richard.crossbow.plist",
    "~/Library/Saved Application State/com.richard.crossbow.savedState",
    "~/Library/WebKit/com.richard.crossbow",
  ]
end
