#!/usr/bin/env python3
"""Writes Casks/*.rb from each app's latest GitHub release (version + SHA256SUMS).

Run by .github/workflows/bump.yml every few hours; safe to run by hand.
A new app = one entry in APPS.
"""
import json, os, re, urllib.request
from pathlib import Path

ORG = "gworkshopapps"
# Apps with no built-in updater: without `auto_updates`, `brew upgrade` keeps them current.
NO_SELF_UPDATE = {"gbackup"}
APPS = {
    # token: repo, name, app bundle, desc, homepage, {arch: (file pattern, extra lines)}
    "gcarve": ("gcarve", "GCarve", "CNC design, toolpath and G-code software", "https://gcarve.app/",
               {"": ("GCarve-{v}-macOS.dmg", "")},
               "  depends_on :macos\n", '  binary "#{appdir}/GCarve.app/Contents/MacOS/gcarve"\n'),  # the command line, since 0.1.66
    "gburn": ("gburn", "GBurn", "Laser engraving and cutting software", "https://gburn.app/",
              {"": ("GBurn-{v}-macOS.dmg", "")}),
    "gsketch": ("gsketch", "GSketch", "3D woodworking design with cut lists", "https://gsketch.app/",
                {"": ("GSketch-{v}-macOS.dmg", "")}),
    "phosphor-vj": ("phosphor", "Phosphor", "VJ software for live visuals, projection mapping and lasers",
                    "https://phosphorvj.com/",
                    {"arm": ("Phosphor-{v}-macOS.dmg", ""),  # ponytail: Apple-silicon build needs macOS 13; no per-arch macOS floor in casks
                     "intel": ("Phosphor-mac-intel.zip", "")}),
    "gamp": ("g-amp", "Gamp", "Music player that wears classic .wsz skins", "https://gampapp.com/",
             {"": ("Gamp-{v}-macOS.dmg", "")}),    # GBackup (owner 2026-12-14): its cask appears by itself once gworkshopapps/gbackup publishes a release with this file
    "gbackup": ("gbackup", "GBackup", "Encrypted, resumable backups to a drive, NAS or cloud storage", "https://gbackupapp.com/",
                {"": ("GBackup-{v}-macOS.dmg", "")},
                '  depends_on arch: :arm64\n  depends_on :macos\n', '  binary "#{appdir}/GBackup.app/Contents/Resources/bin/gbackup"\n', False),  # no in-app updater yet: brew upgrade updates it
}


VERSION = re.compile(r"v\d+\.\d+\.\d+")


def checked(sha):
    """A SHA-256 and nothing else: it is written into a Ruby file"""
    if not re.fullmatch(r"[0-9a-f]{64}", sha):
        raise SystemExit(f"not a checksum: {sha[:40]!r}")
    return sha


def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": "homebrew-tap-bump"})
    tok = os.environ.get("GITHUB_TOKEN")
    if tok and "api.github.com" in url:
        req.add_header("Authorization", f"Bearer {tok}")
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read().decode()


def cask(token, repo, name, desc, home, files, deps="  depends_on :macos\n", extra="", updates=True):
    rel = json.loads(get(f"https://api.github.com/repos/{ORG}/{repo}/releases/latest"))
    if repo == "phosphor":  # new installs get the release with the new look; it is published without GitHub's "Latest" mark
        new = [r for r in json.loads(get(f"https://api.github.com/repos/{ORG}/{repo}/releases?per_page=100"))
               if VERSION.fullmatch(r["tag_name"]) and "<!-- look: new -->" in (r["body"] or "") and not r["draft"] and not r["prerelease"]]
        rel = max(new, key=lambda r: [int(x) for x in r["tag_name"].lstrip("v").split(".")], default=rel)
    tag = rel["tag_name"]
    if not VERSION.fullmatch(tag):
        raise SystemExit(f"odd tag {tag}")
    v = tag.lstrip("v")
    sums_asset = next(a for a in rel["assets"] if a["name"].startswith("SHA256SUMS"))
    sums = {l.split()[-1].lstrip("*"): l.split()[0] for l in get(sums_asset["browser_download_url"]).splitlines() if l.strip()}
    base = f"https://github.com/{ORG}/{repo}/releases/download/v#{{version}}/"

    def block(pattern, extra, ind):
        f = pattern.format(v=v)
        if f not in sums:
            raise SystemExit(f"{token}: {f} missing from {tag} SHA256SUMS")
        sha = checked(sums[f])
        github = next((a.get("digest") or "" for a in rel["assets"] if a["name"] == f), "missing")
        if github and github != "sha256:" + sha:  # the list must describe the file people will get
            raise SystemExit(f"{token}: {f} is {github} at GitHub, not {sha}")
        return f'{ind}sha256 "{sha}"\n\n{ind}url "{base}{pattern.format(v="#{version}")}"\n{extra}'

    if "" in files:
        body = block(*files[""], "  ")
    else:
        body = "\n" + "".join(f"  on_{a} do\n{block(p, x, '    ')}  end\n" for a, (p, x) in files.items()) + "\n"
    return f'''cask "{token}" do
  version "{v}"
{body}  name "{'Phosphor VJ' if name == 'Phosphor' else name}"
  desc "{desc}"
  homepage "{home}"

  livecheck do
    url :url
    strategy :github_latest
  end

{"  auto_updates true" + chr(10) if updates else ""}{deps}
  app "{name}.app"
{extra}end
'''


def jotstation():
    """Jotstation is not on GitHub: its updater feed at jotstation.app/updates/ has the dmg and a one-line SHA256SUMS."""
    sha, f = get("https://jotstation.app/updates/SHA256SUMS").split()[:2]
    v = re.fullmatch(r"\*?Jotstation-([0-9.]+)-macOS\.dmg", f)[1]
    return f'''cask "jotstation" do
  version "{v}"
  sha256 "{checked(sha)}"

  url "https://jotstation.app/updates/Jotstation-#{{version}}-macOS.dmg"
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
'''


if __name__ == "__main__":
    out = Path(__file__).parent / "Casks"
    out.mkdir(exist_ok=True)
    for token, args in APPS.items():
        try:
            text = cask(token, *args)
        except (Exception, SystemExit) as e:  # no release yet, file missing, no answer: keep this cask as it is, do the others
            print(token, "skipped:", e)
            continue
        (out / f"{token}.rb").write_text(text)
        print(token, re.search(r'version "(.+)"', (out / f"{token}.rb").read_text())[1])
    try:
        (out / "jotstation.rb").write_text(jotstation())
        print("jotstation", re.search(r'version "(.+)"', (out / "jotstation.rb").read_text())[1])
    except (Exception, SystemExit) as e:  # feed down or changed: keep the cask as it is
        print("jotstation skipped:", e)
