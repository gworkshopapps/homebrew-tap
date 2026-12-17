cask "gburn" do
  version "0.4.35"
  sha256 "e4ec66f851870f143fc59b04a86a300da5b2f3edbebfa5b41448a088ef31f6e2"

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
