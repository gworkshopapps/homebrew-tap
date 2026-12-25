cask "gamp" do
  version "0.3.50"
  sha256 "b643bc2db8d17d9f4089b56d6571350beae8f83d60f81e0c2862f2864674e390"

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
