cask "phosphor-vj" do
  version "0.5.97"

  on_arm do
    sha256 "640dc372abfe7fef55ba90a6c7e4adc6aa7bebf67d6baaca08a6271982496b06"

    url "https://github.com/gworkshopapps/phosphor/releases/download/v#{version}/Phosphor-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "7c7b8aec62fb722b0fde1464076abe9e4d7544875bfc0f0ef0f96d07eb4ff079"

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
