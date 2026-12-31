cask "gburn" do
  version "0.4.62"
  sha256 "5dbd50ab8c4e01ccb727a64bbcf25377216cb6569cd1d320d53aa890daa233e2"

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
