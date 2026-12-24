cask "gsketch" do
  version "0.1.46"
  sha256 "918fd51cb2809c55bcbfc6b43d6120aaa9f62833675b0322bb62d1a2621fb1e0"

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
