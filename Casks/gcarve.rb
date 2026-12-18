cask "gcarve" do
  version "0.1.74"
  sha256 "1df1a687be5c72f054a6f722af83e80d1fc8a633845100d16b72f91bb7bba634"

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
