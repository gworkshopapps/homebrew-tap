cask "gburn" do
  version "0.4.52"
  sha256 "bdec07e4abb46f7b60bec574018a4ae93a9d5e1dae4b46a959936b6f9683f58a"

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
