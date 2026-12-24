cask "phosphor-vj" do
  version "0.5.86"

  on_arm do
    sha256 "e0720dbcf81977e43ff7bc40ca23bc3410b6369da70527a39c9b46ec5bdbed83"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "35385231959af2edac95f756a437a5b2375ac5a1eade6f98917ac02300139956"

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
