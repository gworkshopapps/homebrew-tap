cask "phosphor-vj" do
  version "0.5.65"

  on_arm do
    sha256 "bdf34b682d13bac6671d4982abb612d9f0483ec03f6d6e89f9f4775bc5942290"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "a1ebdbcebe77ed63eb619377618d4638642525a443768b12260ee1b0079d4fcf"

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
