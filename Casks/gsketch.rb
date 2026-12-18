cask "gsketch" do
  version "0.1.39"
  sha256 "8d360e48eb109b04d77f48437229f4ab0ce4f9ab8ea68311dbacb5b449a52f69"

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
