cask "crossbow" do
  version "0.16.4"
  sha256 "604c7da13bd06c6273766a9856e23d1ed6601dc34ab94f3f48d105080a769152"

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
