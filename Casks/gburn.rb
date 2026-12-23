cask "gburn" do
  version "0.4.44"
  sha256 "8b37eca2218bdf44f303feff16f451f060b64c2ddec1295c6f7d203a951ebf6a"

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
