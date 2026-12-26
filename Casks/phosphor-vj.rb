cask "phosphor-vj" do
  version "0.5.91"

  on_arm do
    sha256 "842757a16763ef2761eaea25fda443ae968943de742d3ea79368a3fcc9ffa6c0"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "896cc79c52e440fea7295b377d63085e48cbfc62bb136708461c58c49199ed79"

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
