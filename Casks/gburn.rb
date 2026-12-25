cask "gburn" do
  version "0.4.50"
  sha256 "42a1517f4b95eb8d19fd5796491e5d05bed2d539729fa36ec242004c8fa70738"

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
