cask "gamp" do
  version "0.3.45"
  sha256 "feb8b0221b18f0effef1774b9e9212ec25275dfe02d849045a652e1fed71bc1f"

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
