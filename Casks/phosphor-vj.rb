cask "phosphor-vj" do
  version "0.5.69"

  on_arm do
    sha256 "4bc2ff0e9a5165f7b205393b7c3e56ddb9798c800164b7635825316db73d6049"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "19eb89ce636365d0bb1db353096b9f6595376b69807c37711b0b3ebfa3335b77"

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
