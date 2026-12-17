cask "gsketch" do
  version "0.1.37"
  sha256 "2212d259fc1c5372fa0158e7dc7897a1223025b0025712ecf451dd30f481a50e"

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
