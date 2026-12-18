cask "gamp" do
  version "0.3.38"
  sha256 "bb9d6dffe9d1b134eb41a5ae742169b3261977ed2421ed9156ed242471ce58e9"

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
