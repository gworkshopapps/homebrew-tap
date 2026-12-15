cask "gcarve" do
  version "0.1.67"
  sha256 "cfd567b8cba1beb42d2599b7107ef31ec3a23c896e60a51bd446f288b8032462"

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
