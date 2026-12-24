cask "jotstation" do
  version "1.1.16"
  sha256 "13d71591b4702dedb9fd2456aeae2252a9913df4afdfcb81154d4a5a6ce5beab"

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
