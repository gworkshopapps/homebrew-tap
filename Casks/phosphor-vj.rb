cask "phosphor-vj" do
  version "0.5.63"

  on_arm do
    sha256 "bbd116215e1c7d0a53f0e8b5d725281aa5756745c5cfb708ab44ee250b597967"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "470bf5db2a894dc7412b9de800368c96b842e3a9c2af19d0ea9a115c5276e8e8"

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
