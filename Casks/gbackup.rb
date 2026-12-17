cask "gbackup" do
  version "0.7.9"
  sha256 "4b998ba2b6801f2103a8a469016909509d4fbdccc0629f0d19b3cf702112bfee"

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
