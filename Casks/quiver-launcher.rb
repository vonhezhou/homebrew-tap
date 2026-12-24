cask "quiver-launcher" do
  version "4.4.0"
  sha256 "96378edc1495f705e13f9b970ce0d0ced5b9ffb42da0e5f455283559853510f7"

  url "https://github.com/QuiverLauncher/quiver-launcher/releases/download/v#{version}/QuiverLauncher_#{version}_universal.dmg"
  name "Quiver Launcher"
  desc "Launcher for downloading, installing, and running apps from GitHub and GitLab"
  homepage "https://github.com/QuiverLauncher/quiver-launcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Quiver Launcher.app"
end
