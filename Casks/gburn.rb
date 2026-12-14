cask "gburn" do
  version "0.4.32"
  sha256 "a6e2686a54ee979ad302669eed1b4692e023e5a42780c59aec1704c08f451d7a"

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
