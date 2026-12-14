cask "gcarve" do
  version "0.1.65"
  sha256 "a6e4790c54f9e6e633893fc5537060e37fac8487d59081ca1e6540f5bca64a36"

  url "https://github.com/gworkshopapps/gcarve/releases/download/v#{version}/GCarve-#{version}-macOS.dmg"
  name "GCarve"
  desc "CNC design, toolpath and G-code software"
  homepage "https://gcarve.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "GCarve.app"
end
