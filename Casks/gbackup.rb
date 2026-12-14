cask "gbackup" do
  version "0.1.0"
  sha256 "768b33b339c30372cf93f8bb198265631c61f694873839272c0d0d6ab3616bac"

  url "https://github.com/gworkshopapps/gbackup/releases/download/v#{version}/GBackup-#{version}-macOS.dmg"
  depends_on arch: :arm64
  binary "#{appdir}/GBackup.app/Contents/Resources/bin/gbackup"
  name "GBackup"
  desc "Backup app for Mac and Windows"
  homepage "https://gbackupapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "GBackup.app"
end
