cask "phosphor-vj" do
  version "0.5.85"

  on_arm do
    sha256 "89fab12774f5d03bfd17af98612798ac001aca6a074db315ff67895645787b72"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "316a3d37f253c1d309dabd2d6312f71d2208a88d47b95baf43080362d0255f50"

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
