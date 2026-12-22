cask "gamp" do
  version "0.3.43"
  sha256 "4cfb27b8693beaa43d04414785838e930fb8f5ca1530495f7a7eed7061e9bfa5"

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
