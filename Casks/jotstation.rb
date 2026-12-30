cask "jotstation" do
  version "1.1.22"
  sha256 "53909cbc11c4cb4ffd4a3080021c318e97f5ae7f90a13ec9184c3dce7e07f7c8"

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
