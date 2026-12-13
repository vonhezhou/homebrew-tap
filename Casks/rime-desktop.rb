cask "rime-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.8"
  sha256 arm:   "2f66a3dca45a23f2bb7ddc01d829c6f8dedf48adbe3557ba792881546a1cf954",
         intel: "88136f63ddff0d3cfad7a8338c5e381aee0d5baa035af16527cd42c3b087fc1a"

  url "https://github.com/oodzchen/rime-desktop/releases/download/v#{version}/rime-desktop-v#{version}-macos-#{arch}.dmg"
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
