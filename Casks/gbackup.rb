cask "gbackup" do
  version "0.3.1"
  sha256 "cb60cf170080a95cadc8619e61c3db47516145d95a54db57be2cc41a1afb4bdd"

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
