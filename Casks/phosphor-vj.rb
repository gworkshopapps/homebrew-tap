cask "phosphor-vj" do
  version "0.5.62"

  on_arm do
    sha256 "cecd313f9c830423f731677a761bff677e2d476b2c058dc49d4c6364ef3ba493"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "a67e3feedbee4a499fc07b960366524723fe5fda6fb4ef17c335cf527eb586ef"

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
