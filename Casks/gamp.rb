cask "gamp" do
  version "0.3.56"
  sha256 "4cb209e3da8df5387c50a440a1761c4f90bc455fa9cd603fb6c725e151f2c86b"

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
