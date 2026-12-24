cask "gamp" do
  version "0.3.48"
  sha256 "62b9f34f0d7e4269c181d375e02dad5dd0b48f6daf22272e666572cf88737f21"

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
