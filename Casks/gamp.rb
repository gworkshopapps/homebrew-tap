cask "gamp" do
  version "0.3.39"
  sha256 "0878f53645c051abd94deb2419605ebd1c68a0d00cafe61fd6d4f0965587739e"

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
