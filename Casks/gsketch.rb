cask "gsketch" do
  version "0.1.42"
  sha256 "0714f67cb2a67d084b8928d84ae2a6878a537b7b3da72446338736ddc09d6931"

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
