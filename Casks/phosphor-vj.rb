cask "phosphor-vj" do
  version "0.5.77"

  on_arm do
    sha256 "d0479de2960f73117b3833e5ed9819d3ff6957305f495c2fcadb658f902a1a5a"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "ed8264e61caf2943f51c270a9347e35422ed3843e3c4d5fa643b211361f16509"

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
