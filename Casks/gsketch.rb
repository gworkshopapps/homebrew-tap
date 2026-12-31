cask "gsketch" do
  version "0.1.55"
  sha256 "fbc4aa1bd69424aef8304f3347eac165d77b05aefcc2b799510a09e2505e8629"

  url "https://github.com/gworkshopapps/gsketch/releases/download/v#{version}/GSketch-#{version}-macOS.dmg"
  name "GSketch"
  desc "3D woodworking design with cut lists"
  homepage "https://gsketch.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "GSketch.app"
end
