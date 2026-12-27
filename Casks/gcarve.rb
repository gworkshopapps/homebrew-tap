cask "gcarve" do
  version "0.1.88"
  sha256 "025bf09a09fbd0ead8ad986bc890362a6b8adb8727c7039977c83c431f5d83cd"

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
  binary "#{appdir}/GCarve.app/Contents/MacOS/gcarve"
end
