cask "quiver-launcher" do
  version "4.0.0"
  sha256 "4a64a121889c0b479d4a4c52c48dc0a644eef94f9ddd874b5430a57bccc82e2b"

  url "https://github.com/tgeorgiadis/quiver-launcher/releases/download/v#{version}/QuiverLauncher_#{version}_universal.dmg"
  name "Quiver Launcher"
  desc "Launcher for downloading, installing, and running apps from GitHub and GitLab"
  homepage "https://github.com/tgeorgiadis/quiver-launcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Quiver Launcher.app"
end
