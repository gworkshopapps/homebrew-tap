cask "gcarve" do
  version "0.1.96"
  sha256 "8c3dbd9e6ca416c1df3e6920631f563f3c6252cb27cf96bff7dbf2e5d553811a"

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
