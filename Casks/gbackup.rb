cask "gbackup" do
  version "0.7.19"
  sha256 "fdbfcd5ff20cc5516fb5947dad87c3d69ae8f710b0543d7acc6ce286ab86246d"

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
