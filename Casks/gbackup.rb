cask "gbackup" do
  version "0.6.2"
  sha256 "6d4331794e52dc8fe1aba38794243900e51d000ad1854fbcd1808cd6321491fd"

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
