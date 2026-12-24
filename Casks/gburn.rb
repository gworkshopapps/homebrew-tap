cask "gburn" do
  version "0.4.48"
  sha256 "eecd3edbc25fdf7ae1d24a324464169e0d48e837beec93d0925d68ba1bb61e96"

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
