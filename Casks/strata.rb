cask "strata" do
  version "0.2.47"
  sha256 "8ba3a41788a49037b8e5eb164d7f434ce2172793569ff0d0f2f3f9561b15a778"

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
