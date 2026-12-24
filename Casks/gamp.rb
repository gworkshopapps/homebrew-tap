cask "gamp" do
  version "0.3.47"
  sha256 "9bd290cc06d84ac80a17992d88ec8186ebb389f339471d81f6b335f7e6c3627f"

  url "https://github.com/gworkshopapps/g-amp/releases/download/v#{version}/Gamp-#{version}-macOS.dmg"
  name "Gamp"
  desc "Music player that wears classic .wsz skins"
  homepage "https://gampapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Gamp.app"
end
