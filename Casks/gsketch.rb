cask "gsketch" do
  version "0.1.40"
  sha256 "40502b5962dc1a26439ded8d2f278a96f33eaaf00e7ee895217fe41dae39bc3f"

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
