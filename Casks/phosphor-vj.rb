cask "phosphor-vj" do
  version "0.5.84"

  on_arm do
    sha256 "537f14339c5bf44eef90ad0a28481cda959de3f14a98eb5715f4fac98d0b5952"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "c2dd547a330f4e91aeef52364cf51d60e90808851d23ed6d2f6bea1cf8e5735e"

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
