cask "gsketch" do
  version "0.1.48"
  sha256 "4126fee44120b3f741ddba04fce50c6aba987f8c58cdceba3e8e128bc00b2f3a"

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
