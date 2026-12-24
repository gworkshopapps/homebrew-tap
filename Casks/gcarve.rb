cask "gcarve" do
  version "0.1.83"
  sha256 "8491e1848324e9b96a373ef7a7ca3c89ac4ab48bcbba5836904b451a0e9f0ea6"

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
