cask "phosphor-vj" do
  version "0.5.71"

  on_arm do
    sha256 "781e401d672e10f1a0df25aedc836ebea1ea8ea6af6304c7089efca9e8dca7fb"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "e13ecd828dc715670b9fd1cbeab65acf52b3cacdcf21e3d02b46746e6eba3994"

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
