cask "gburn" do
  version "0.4.54"
  sha256 "f1ff1f685270b6669a55690c15b81e61460ea9e16fca700570793eea7800fff4"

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
