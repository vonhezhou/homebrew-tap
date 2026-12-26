cask "quiver-launcher" do
  version "4.4.1"
  sha256 "6ac527ad34723e01723b12454b28a7f5ef5eba5696be8fa6b615533760bfff9e"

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
