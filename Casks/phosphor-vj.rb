cask "phosphor-vj" do
  version "0.5.73"

  on_arm do
    sha256 "a40f45e7ab0458265851e11d9daac1b03c5500cb9e5e79d27d88af7b001c93ae"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "fe0e084960b82629152c376e304b2e89d1a4fceb2a9cc16da985211ee9717045"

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
