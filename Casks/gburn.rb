cask "gburn" do
  version "0.4.36"
  sha256 "cd47c1493d5e97390172f4c969d4ac00635f280b7ed73156d6fe5f683ca48660"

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
