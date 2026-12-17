cask "gsketch" do
  version "0.1.36"
  sha256 "54560833ad0a92c6c1f42563fb174b036f295bbbb15eef43453ecbe9f5130bad"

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
