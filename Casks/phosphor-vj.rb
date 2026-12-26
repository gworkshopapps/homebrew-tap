cask "phosphor-vj" do
  version "0.5.90"

  on_arm do
    sha256 "19d1f8fec512f2a76a85dc0da097fe924ce7a1ecff373f7e816a07440d0f33e9"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "dd797ec30fdb16c63dfb5d4d233bf11cddedc14fe78f7c6ba6355f771e9ecdb0"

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
