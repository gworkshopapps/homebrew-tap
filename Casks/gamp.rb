cask "gamp" do
  version "0.3.59"
  sha256 "8612a9d2965ce29ed0b281a2348ea92c44fa8772b0087b1af5752074195fb303"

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
