cask "gburn" do
  version "0.4.41"
  sha256 "b60ab0ff32482a6cc2da16ff1c040ead24456da5d81c1847e32ab7d8664ec5e0"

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
