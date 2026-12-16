cask "phosphor-vj" do
  version "0.5.67"

  on_arm do
    sha256 "011ac2856f30034cc54824f260a0e437ba3b8d88e3e48c6b8098255bd4c6266e"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "9f09b8875ef4f59fb5728a43627229e61c4f95b6d979a2d152c3d0cfaec41f9b"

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
