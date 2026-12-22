cask "gburn" do
  version "0.4.40"
  sha256 "62c443ccb711968752ec7846c2ee6163fd35f3de54536722f3d85bffc212d277"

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
