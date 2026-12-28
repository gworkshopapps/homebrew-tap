cask "phosphor-vj" do
  version "0.5.96"

  on_arm do
    sha256 "ff36dde99357c1c0ef3d7146785e7dfd71c37a814411e2c7ec8b342af41cabe1"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "3cde6c6c5f5783a4adab91287b12a5ad1ade83966f4d1e1ca532553b2e32ce39"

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
