cask "phosphor-vj" do
  version "0.5.72"

  on_arm do
    sha256 "4e145669e3db9c8643de4a262ff342021de32fa8ba0890477d2c1aa48227d37b"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "b62d61cdcb0d9f57521fc56a81be70987b40780f0ebf0c9fa8ce71bd244da30e"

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
