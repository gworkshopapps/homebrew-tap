cask "phosphor-vj" do
  version "0.5.83"

  on_arm do
    sha256 "e3c15155bb8847c17767c781d3a49b4b4c52cab09456b4a13dd6f2bd3f887448"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "7b2f3aaadfc2b15e8c693a8931527d14606ccb75e3f8467b71f11d2d2b8be754"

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
