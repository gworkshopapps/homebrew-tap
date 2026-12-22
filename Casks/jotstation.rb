cask "jotstation" do
  version "1.1.11"
  sha256 "e87f432404cd6581d76e98f69dd44fcf9bf433fb92fa544f13adf5308c091ce4"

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
