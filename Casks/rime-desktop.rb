cask "rime-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.7"
  sha256 arm:   "1210b5f37efbb2a888a0b93ea60faa0fe1a7480eac6597bd5d4148317b835d4f",
         intel: "14cc595790de16bb1003f1f06a99e5c26d869ef22465fbc73aaa5f5b75facb33"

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
