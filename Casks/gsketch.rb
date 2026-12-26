cask "gsketch" do
  version "0.1.50"
  sha256 "225953ed373f6ba54d719abce9f04f1e95e5db594c6240f3ed40d6676c5d8a47"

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
