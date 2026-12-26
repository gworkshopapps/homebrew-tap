cask "gsketch" do
  version "0.1.49"
  sha256 "6731e73aaf5c6d86e5433dc0a3a63511ed454827185f44da978f369eed473b51"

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
