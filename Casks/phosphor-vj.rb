cask "phosphor-vj" do
  version "0.5.95"

  on_arm do
    sha256 "d94a609e064f800d4c03f5a9c216b9a71756ea8f500405b1731c0f9023a80c76"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "6f75be70c267e21b361de6a88de09c792809012f3c4e8a63d166af95d287ef80"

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
