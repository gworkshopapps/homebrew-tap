cask "gsketch" do
  version "0.1.52"
  sha256 "a3ef4daecbee6303f3bce13600c1cc84969e399e7c0d7d0977244355d9327665"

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
