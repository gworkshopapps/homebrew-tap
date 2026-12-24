cask "gburn" do
  version "0.4.49"
  sha256 "311acca8897a3c1ae71c931f28dc8d4f7f5b2d18bc7e425cc07d352a8ab8ece5"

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
