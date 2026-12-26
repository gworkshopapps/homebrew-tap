cask "gamp" do
  version "0.3.54"
  sha256 "90f6200c5eae914fd297d505bc5a59de8b20c214a122cacc71bcb79d7532bfd0"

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
