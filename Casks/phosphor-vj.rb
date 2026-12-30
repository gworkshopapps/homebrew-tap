cask "phosphor-vj" do
  version "0.5.100"

  on_arm do
    sha256 "1341f3b0c11d398e83f95005138390a4e2905a852d9e57173ed26a932f86fc1f"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "e52e83ae4e8025e6d06c391a140ba3abef249d861e369e39d2476279007a730e"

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
