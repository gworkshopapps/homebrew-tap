cask "phosphor-vj" do
  version "0.5.93"

  on_arm do
    sha256 "7464e5a60e761d70952f4824f04a391168fe8b707df3182a40427cd9aee0e72c"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "f3aa3de56c9e77ee66f83b8121aff1a32ce1a8e3ef49e219cbefb88151eb4fad"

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
