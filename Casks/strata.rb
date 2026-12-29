cask "strata" do
  version "0.2.45"
  sha256 "61c0836bd46b5c42b53235ecc1af6f4891ee8048f7e6767111767632f9131dac"

  url "https://github.com/Niko1221/Strata/releases/download/v#{version}/Strata-#{version}-macos-arm64.dmg"
  name "Strata"
  desc "Local AI desktop app for chat, coding, and images"
  homepage "https://github.com/Niko1221/Strata"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Strata.app"

  zap trash: [
    "~/Library/Caches/ai.strata.desktop",
    "~/Library/Preferences/ai.strata.desktop.plist",
    "~/Library/Saved Application State/ai.strata.desktop.savedState",
    "~/Library/WebKit/ai.strata.desktop",
  ]
end
