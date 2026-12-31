cask "gsketch" do
  version "0.1.54"
  sha256 "16532469ae77de03efb743fb6ddefea891e88db01c4c9c7dd4b2a353672b5445"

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
