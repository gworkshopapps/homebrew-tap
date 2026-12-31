cask "gamp" do
  version "0.3.60"
  sha256 "9cd718587ce3f6528cfbf3339a9eb966cb0756f919cb3892158c24e2a135bb36"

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
