cask "phosphor-vj" do
  version "0.5.74"

  on_arm do
    sha256 "8eb0f47ccb06e27b47385c77372d4f04fe3ac3dc091534096defbd4e6e248ca3"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "bd3d60153e87105beef78a503ea73011d3be3ef4f6eeda8f7ee13478cc800734"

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
