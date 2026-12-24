cask "gburn" do
  version "0.4.47"
  sha256 "858234d8dc5be7baf42732cbccb825c154df4044229bef7d79e3bb2391b17daa"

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
