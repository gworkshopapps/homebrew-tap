cask "phosphor-vj" do
  version "0.5.87"

  on_arm do
    sha256 "b4b7693b226f29b59574cb26ca57d808829165bed27b1037675f1bb67f5bcb7c"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "879120e82c0c0d9f20dd71e539e517641bfe91f0448d978d92a4345d4e59a91e"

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
