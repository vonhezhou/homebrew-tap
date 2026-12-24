cask "strata" do
  version "0.2.41"
  sha256 "98c4a8492cbd54f95bd490415d89012d5d960d297535682b49405eb224f71752"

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
