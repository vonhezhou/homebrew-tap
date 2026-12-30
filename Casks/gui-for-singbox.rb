cask "gui-for-singbox" do
  version "2.0.0-dev"

  on_arm do
    sha256 "5d04008fae8d5d5bb48b3ed01d7ae02f7952fbed177b176a1d1dc7f2a0a6fffd"

    url "https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/download/v#{version}/GUI.for.SingBox-darwin-arm64.zip"
  end
  on_intel do
    sha256 "0fe3d4f6e970bf3a57b182dee2ff1b252be4f7a8e452db75ed005cbdcbf04d42"

    url "https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/download/v#{version}/GUI.for.SingBox-darwin-amd64.zip"
  end

  name "GUI.for.SingBox"
  desc "Graphical user interface for sing-box"
  homepage "https://github.com/GUI-for-Cores/GUI.for.SingBox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "GUI.for.SingBox.app"
end
