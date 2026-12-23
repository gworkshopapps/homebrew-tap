cask "gburn" do
  version "0.4.45"
  sha256 "1dfb604d439f06d252629e70a7fc29f7c67cf4b0ddd44e2b37ef94228dd7801a"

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
