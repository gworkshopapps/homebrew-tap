cask "gamp" do
  version "0.3.55"
  sha256 "da2f9c6ab7c6114372ee55d73d19cd1dfb1c467522ddeb573d4611ba413e1267"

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
