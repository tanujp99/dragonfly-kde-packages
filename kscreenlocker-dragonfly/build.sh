#!/usr/bin/env bash
# Builds kscreenlocker-dragonfly from Arch's own kscreenlocker recipe for the version Arch ships today,
# plus dragonfly.patch. Prints the built version.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
ver=$(pacman -Si kscreenlocker | awk -F': ' '/^Version/{print $2; exit}')   # e.g. 6.8.4-1
git clone -q --depth 1 --branch "$ver" https://gitlab.archlinux.org/archlinux/packaging/packages/kscreenlocker.git "$work/pkg" 2>/dev/null \
  || git clone -q --depth 1 https://gitlab.archlinux.org/archlinux/packaging/packages/kscreenlocker.git "$work/pkg"
cd "$work/pkg"
cp "$here/dragonfly.patch" .
python3 - <<'PY'
import re
s=open('PKGBUILD').read()
s=s.replace("pkgname=kscreenlocker\n","pkgname=kscreenlocker-dragonfly\n_pkgname=kscreenlocker\n",1)
s=s.replace("$pkgname-$pkgver","$_pkgname-$pkgver")
s=s.replace("pkgdesc='Library and components for secure lock screen architecture'",
 "pkgdesc='KDE lock screen, Dragonfly build: face and fingerprint run alongside the password and keep listening while faded'")
s=s.replace("groups=(plasma)","groups=(plasma)\nprovides=(\"kscreenlocker=$pkgver\")\nconflicts=(kscreenlocker)\nreplaces=()")
s=re.sub(r"source=\(", "source=(dragonfly.patch\n        ", s, count=1)
s=re.sub(r"sha256sums=\(", "sha256sums=('SKIP'\n            ", s, count=1)
s=s.replace("build() {","prepare() {\n  patch -d $_pkgname-$pkgver -p1 < dragonfly.patch\n}\n\nbuild() {",1)
open('PKGBUILD','w').write(s)
PY
makepkg -s --noconfirm --skippgpcheck >&2
mkdir -p "$here/../out"; cp ./*.pkg.tar.zst "$here/../out/"
echo "$ver"
