cask "crossbow" do
  version "0.16.3"
  sha256 "28a9392dd53cbfe1581b8c6c6fc9204a04e666fd78872396240966b1a6909ebd"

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
