cask "phosphor-vj" do
  version "0.5.75"

  on_arm do
    sha256 "ba91eeff57c972d322c5662e99aafa33bf4c38bb7f1352d539be3224be79b9f5"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "152c9071d21064ff71f38f810998ea5cbc1a15532bd3ef6e364a9a9bcd330dc4"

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
