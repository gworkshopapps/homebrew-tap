cask "gburn" do
  version "0.4.34"
  sha256 "4e4cfd68c8de35d8108c2acc14ff01321dd29d3e8cb9138c01e69d60890b9eea"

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
