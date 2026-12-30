cask "gburn" do
  version "0.4.59"
  sha256 "b439e28103e566dd8e20ef47b9ed249f3acd7723f3b89872b1c9ea40c4e00371"

  url "https://github.com/gworkshopapps/gburn/releases/download/v#{version}/GBurn-#{version}-macOS.dmg"
  name "GBurn"
  desc "Laser engraving and cutting software"
  homepage "https://gburn.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "GBurn.app"
end
