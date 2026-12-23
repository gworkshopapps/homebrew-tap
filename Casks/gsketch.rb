cask "gsketch" do
  version "0.1.43"
  sha256 "7916ea11b0b7fb0b53d99e11c5acb0d807815591a3c02f2f1583b6c7f38f958d"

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
