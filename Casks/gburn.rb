cask "gburn" do
  version "0.4.46"
  sha256 "15732bf61f5b829b4a1e0c178a8fca03deda3cb7d9a63a02d8df164e18c1b74b"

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
