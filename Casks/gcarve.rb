cask "gcarve" do
  version "0.1.64"
  sha256 "c65c3529894bacec23d430f67f52899bf50b759a999f50fc2a6642e31538f360"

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
