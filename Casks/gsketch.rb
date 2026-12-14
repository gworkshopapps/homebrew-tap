cask "gsketch" do
  version "0.1.34"
  sha256 "d11dca9db594928e1aeec0bd531840968ef8128154b85af97282a4eedeb99e1e"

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
