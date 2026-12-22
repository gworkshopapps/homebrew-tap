cask "gburn" do
  version "0.4.39"
  sha256 "d70c0705db7d18a6cce925c624c6454f892624ea89dfa2804ba4e7f3a2ead50a"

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
