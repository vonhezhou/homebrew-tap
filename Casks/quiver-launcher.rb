cask "quiver-launcher" do
  version "4.1.0"
  sha256 "c24b975f8dd59a3d784dfa4885044cb9c8e69335eefe79c56cb3f11e2a84a6a9"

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
