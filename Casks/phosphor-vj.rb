cask "phosphor-vj" do
  version "0.5.99"

  on_arm do
    sha256 "34c9771388626a2c9eb8e9345e72f1f537e7a5145713fbfb8f000a7f481bd7fa"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "6a03d013d57b06e4192505b36400bc4b0a2ef6c26058bdc4ffc964ddd24983be"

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
