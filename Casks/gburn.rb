cask "gburn" do
  version "0.4.63"
  sha256 "7be01853f9c70c1e75d56c0840268a117f1642c84f356fd4f9baf4e4e8385bac"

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
