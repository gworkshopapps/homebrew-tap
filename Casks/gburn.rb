cask "gburn" do
  version "0.4.43"
  sha256 "ff7a66deff3de8946811d64785b47dc778009ac3ef2fe0a642165fb88d6c6246"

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
