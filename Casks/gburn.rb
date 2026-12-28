cask "gburn" do
  version "0.4.55"
  sha256 "f5f00e81fe1f9cd12ea08c01c52c9d44c28ec942d3de09b0225dcd90726f4188"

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
