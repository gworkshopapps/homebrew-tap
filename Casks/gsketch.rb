cask "gsketch" do
  version "0.1.44"
  sha256 "49b2b4f29566a5c1c5d3bf43ef39dda8a73fe405e5d77f1280ee6dad694b0861"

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
