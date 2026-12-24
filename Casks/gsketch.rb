cask "gsketch" do
  version "0.1.47"
  sha256 "4fe9393a2ae95b13c6e1cf86885f91237aedfd7872eeeb59349860e8fbdf70de"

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
