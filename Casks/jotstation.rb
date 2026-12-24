cask "jotstation" do
  version "1.1.15"
  sha256 "0b7cf6ccb50f0ad6e0418e0c00add54903836228a5547cf6b508b5dfdfff9492"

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
