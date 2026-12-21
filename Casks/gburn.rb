cask "gburn" do
  version "0.4.38"
  sha256 "e25951eb7bf62d76c3bd58ccd0bd8b9131ba296f7b1b0106e387e75645576b19"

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
