cask "gamp" do
  version "0.3.49"
  sha256 "af48158acabad644999ef58a4cabd78d7d475bdc408f3f0cf457eb0abb965efb"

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
