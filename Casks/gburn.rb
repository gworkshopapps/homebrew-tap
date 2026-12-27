cask "gburn" do
  version "0.4.53"
  sha256 "021f666d735dba87e64f58bed9df75a8894b13c2c05d639a4544c5abb94f40db"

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
