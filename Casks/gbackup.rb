cask "gbackup" do
  version "0.7.12"
  sha256 "3ab8b6fbf5ca585518e0d884bb60929669f2fe1c0518b2a042257147d961e2e4"

  url "https://github.com/gworkshopapps/gbackup/releases/download/v#{version}/GBackup-#{version}-macOS.dmg"
  name "GBackup"
  desc "Encrypted, resumable backups to a drive, NAS or cloud storage"
  homepage "https://gbackupapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "GBackup.app"
  binary "#{appdir}/GBackup.app/Contents/Resources/bin/gbackup"
end
