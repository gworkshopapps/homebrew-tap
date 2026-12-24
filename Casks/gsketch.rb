cask "gsketch" do
  version "0.1.45"
  sha256 "a9e304783b95a47ee6c397740e472ea11052f41f33dfc1ef8fff11a9735fb587"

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
