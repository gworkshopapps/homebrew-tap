cask "gsketch" do
  version "0.1.51"
  sha256 "71aedaa135736cc3dcdae89cd1d3a6a315aa14abeb126cf26214911635b49a87"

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
