cask "jotstation" do
  version "1.1.25"
  sha256 "c685322266022ae4a50a859f8469983409637f534186db57d05953ea8060005a"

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
