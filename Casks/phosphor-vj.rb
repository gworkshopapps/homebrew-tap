cask "phosphor-vj" do
  version "0.5.78"

  on_arm do
    sha256 "7257dec74e21d0c259b05c82045850a42dfc282c8f9839ec107264682072cfe3"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "b01a31b86ea944a47904de64071f8f232da4636e1f30d5001c7f945c37f353ca"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-mac-intel.zip"
  end

  name "Phosphor VJ"
  desc "VJ software for live visuals, projection mapping and lasers"
  homepage "https://phosphorfx.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Phosphor.app"
end
