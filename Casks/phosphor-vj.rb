cask "phosphor-vj" do
  version "0.5.80"

  on_arm do
    sha256 "9202f796d41fc97182771c9c377d508f6e2724a4d100f4157dbc3026812d8c9c"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "59d0a86a7f7329ab2e360d3e9bb037882c02a4439f25b30b8365a071bb8adaf8"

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
