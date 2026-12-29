cask "phosphor-vj" do
  version "0.5.98"

  on_arm do
    sha256 "d19480539a45a27bb318034862d7262a733d8b07ad9b14af0daf9f0925155e98"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "75070ad2e7ab1f99a9a33d3e899770c5e85122debb6c63712ffdb4aab9eccb68"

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
