cask "gburn" do
  version "0.4.60"
  sha256 "241daa9dc00f9a7a976f3eba036c008434868ccd75b005697390ebdf2c5a8518"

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
