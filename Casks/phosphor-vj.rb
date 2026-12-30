cask "phosphor-vj" do
  version "0.5.101"

  on_arm do
    sha256 "f0e5e9f124be8938210d2bb66718bb2c2383b450c9e6867ca80bf70f31bbb84c"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "b740a7fa5b79a0fa55e44969f8b7fbf70b6168f39976d9b1567c59d33e7e3abf"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-mac-intel.zip"
  end

  name "Phosphor VJ"
  desc "VJ software for live visuals, projection mapping and lasers"
  homepage "https://phosphorvj.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Phosphor.app"
end
