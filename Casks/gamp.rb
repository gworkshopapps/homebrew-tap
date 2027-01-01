cask "gamp" do
  version "0.3.62"
  sha256 "498235ddd1e1e869dc0fed7554dd4e2b29b806227568c5f7c8d765867e2b947e"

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
