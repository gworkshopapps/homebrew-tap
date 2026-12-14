cask "gamp" do
  version "0.3.37"
  sha256 "758c6ec2695b6761852c2f1152ce0d3b9ddaccf20efe99f686f73fd2e094beee"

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
