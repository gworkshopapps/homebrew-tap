cask "phosphor-vj" do
  version "0.5.82"

  on_arm do
    sha256 "677e2fd2d2d0e82db2f31cacbf5e045acc0bc9f9499d2c91bd57dd02e54bad31"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "0494fe98ef4f50419022f179569fb9d7ec174eda070ad10fdb04376976aad8df"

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
