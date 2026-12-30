cask "phosphor-vj" do
  version "0.5.102"

  on_arm do
    sha256 "3abac878e7f45223ef2a1b29103507c552d43569bc917cb087b642e4b5e3c0af"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "43e524ae1432355745cf233bf712491c9feec0f95b87da29fcfeee61df32e5a6"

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
