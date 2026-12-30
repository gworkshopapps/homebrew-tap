cask "gburn" do
  version "0.4.57"
  sha256 "ed0d26f51c71cc3a8ad57e9cdc4d17c3520ac44a98c8304880c5b11ab7b1a379"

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
