cask "phosphor-vj" do
  version "0.5.70"

  on_arm do
    sha256 "88f7490030124d0f39c070bbcdb855ab56c25050867b3b63a9eb80c2eed97385"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "2802f67c524e98a005b24a61d194acbe308901fa8f53e885337851036e83c062"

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
