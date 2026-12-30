cask "gburn" do
  version "0.4.58"
  sha256 "5afed8e343a550ca40ebd0847bffdf440c1c0a4c3e29154b170ea546b8e33b6b"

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
