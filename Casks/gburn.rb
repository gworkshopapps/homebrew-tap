cask "gburn" do
  version "0.4.51"
  sha256 "7d330ca5118f96aaf42b81ce0a6194df3dfaa391c9f9e5428f67c32dd1d0afb2"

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
