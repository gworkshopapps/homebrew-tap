cask "phosphor-vj" do
  version "0.5.79"

  on_arm do
    sha256 "222533eb68f45c605bd0b5f63827d8e4ecc80fcd1088a205892ac986606f31b7"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "7883b97e8d008d251e1a6eeacb9c343106fa17a54d93ca4a85097b70034836d6"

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
