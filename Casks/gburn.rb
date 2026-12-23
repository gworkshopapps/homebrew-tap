cask "gburn" do
  version "0.4.42"
  sha256 "86f573e13dac2de28910bc35ad71ad1e104fd01e919add2d262970105d3682e9"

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
