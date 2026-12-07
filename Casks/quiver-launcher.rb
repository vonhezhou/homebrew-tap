cask "quiver-launcher" do
  version "4.2.1"
  sha256 "4ec2a1072d5bc1d0e3736bc46fba816627b36ac29a62a4adeec306ed16685962"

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
