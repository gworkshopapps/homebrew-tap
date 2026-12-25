cask "phosphor-vj" do
  version "0.5.88"

  on_arm do
    sha256 "9b4ed1f9338eb78cd0fca61d849536b38a42209f723c1e439fc2fec23141a1b1"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "981cf89cf3bcf4809f1040ccc338c4e80a6b2b4f3aba67278a95825518558b62"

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
