cask "gburn" do
  version "0.4.61"
  sha256 "496a32a0e28952730f682af67ebe23dd89475cc759cf93fd7148c4c2c5c7e09e"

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
