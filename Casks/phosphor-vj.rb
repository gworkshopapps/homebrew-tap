cask "phosphor-vj" do
  version "0.5.64"

  on_arm do
    sha256 "384a1d94d1b9bf10ed193f20ea3e0a33113dc97e144b6eb6d970b247b0d02b74"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "b5197468d25f6652aec2eaa48d975ae82abcac2c9ac3a9631a7d7c793184375a"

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
