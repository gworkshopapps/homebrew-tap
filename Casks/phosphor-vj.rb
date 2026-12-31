cask "phosphor-vj" do
  version "0.5.103"

  on_arm do
    sha256 "0ee7bd80ae7fcf17cca453fff4a8bbea869351e66a42bf625b08581d7db8bac5"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "eb69b6d86d3404fb1eb43dac589ab51953800d03d3672364403fafb3deb4181b"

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
