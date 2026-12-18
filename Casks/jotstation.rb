cask "jotstation" do
  version "1.1.8"
  sha256 "2e8c618cc366681ad253df6ffb119326ca9179567c1f7831bc6ce7ce10165bc2"

  url "https://jotstation.app/updates/Jotstation-#{version}-macOS.dmg"
  name "Jotstation"
  desc "Notes app for Synology Note Station"
  homepage "https://jotstation.app/"

  livecheck do
    url "https://jotstation.app/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Jotstation.app"
end
