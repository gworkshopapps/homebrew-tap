cask "phosphor-vj" do
  version "0.5.94"

  on_arm do
    sha256 "51cb10d11ac28b0bd68b7b65fd8daf0a7b7434737b548db714ffbd88818dee1a"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "de127884a65a7019f9b62bf1c9b927f825a685d5ee3c0e1ce8fcdd302c66ff16"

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
