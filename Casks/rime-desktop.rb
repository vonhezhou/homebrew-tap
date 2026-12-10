cask "rime-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.6"
  sha256 arm:   "35fed0d39b460cc44235a5f38fc0c43f3934fd9dbe6ed733e666836ffdee4493",
         intel: "3e621e470d2a4aedc028821e27392e5454210a6686536ffd472c8f8ff00f31f7"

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
