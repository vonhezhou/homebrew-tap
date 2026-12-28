cask "rime-desktop" do
  version "0.7.0"
  sha256 "35ee09c31edd787eebe2255b1b769d17fcac4c62379b519fd4e3068fc0f66a55"

  url "https://github.com/oodzchen/rime-desktop/releases/download/v#{version}/rime-desktop-v#{version}-macos-universal.dmg"
  name "Rime Desktop"
  name "裘钟"
  desc "Graphical configuration tool for Rime input methods"
  homepage "https://github.com/oodzchen/rime-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "RimeDesktop.app"

  zap trash: [
    "~/Library/Preferences/io.github.oodzchen.rime-desktop.plist",
    "~/Library/Saved Application State/io.github.oodzchen.rime-desktop.savedState",
  ]

  caveats <<~EOS
    Install and enable Squirrel (Rime) before using Rime Desktop.
  EOS
end
