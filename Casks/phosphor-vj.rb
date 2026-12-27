cask "phosphor-vj" do
  version "0.5.92"

  on_arm do
    sha256 "37a86b67c127f9ee9eec159420b24aa8c5f27bd3ebe7bc730ebc6ffd99dc9620"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "47c582f50ea573be516b5800c731bed648f4568362a28eb1c89b190ebb519d8d"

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
