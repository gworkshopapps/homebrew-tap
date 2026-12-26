cask "gamp" do
  version "0.3.52"
  sha256 "5450702ce679f9a5644d3b61fa11092dc4d984410eea7f46391ee0c37d8fbcdf"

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
