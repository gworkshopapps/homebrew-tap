cask "phosphor-vj" do
  version "0.5.81"

  on_arm do
    sha256 "ca44840c0c72e08d525ec4ab1a18107bd17c7f794ac28ba01425d99f0bc806e0"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "b56260154b5a24f5b1e2f844a188be7aab4f86892404952e688dd0e50614200f"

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
