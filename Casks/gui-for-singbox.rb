cask "gui-for-singbox" do
  version "1.30.0"

  on_arm do
    sha256 "b2fb6b8d3ba95e467cc8ed34e0599c8f986d0ee8fa935523c1d5f94569997bda"

    url "https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/download/v#{version}/GUI.for.SingBox-darwin-arm64.zip"
  end
  on_intel do
    sha256 "8610de0d419497f462442b78254e1eb48c90d38998a899f11998f419dd20487f"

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
