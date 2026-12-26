cask "phosphor-vj" do
  version "0.5.89"

  on_arm do
    sha256 "87dddea288b16cf4ebe754991b0c71a80717414a4d3b6e1384f723b9630eec5c"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "231fbff86ddd5a38f59ba637fe77e27d38fe68e5aad6e18ab1fcc367350a4c3d"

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
