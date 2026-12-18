cask "gsketch" do
  version "0.1.38"
  sha256 "494ea5e1bd8ea207e274b485f3fbfd4b5bc614c6dcfa55ca1af62883c4340984"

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
