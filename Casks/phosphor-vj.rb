cask "phosphor-vj" do
  version "0.5.76"

  on_arm do
    sha256 "b402942f1395db52f3bcfc09377feed2c9254afd508e4d25544b0f85c77cdfb6"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "3a724ff2059c2a6e50a1c7b7da9f5b67dfac72257049498d227740f68341c69d"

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
