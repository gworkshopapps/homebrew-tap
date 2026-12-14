cask "gburn" do
  version "0.4.33"
  sha256 "03541a9834d0ac228564afd4538af2e587dc9c7fd37c9d2dd034df4445f46b41"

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
