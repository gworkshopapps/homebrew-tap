cask "gburn" do
  version "0.4.56"
  sha256 "2ac888c4c778b24663aebffb04bde2fd4aa848e02e283c42faf2de389caaddb3"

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
