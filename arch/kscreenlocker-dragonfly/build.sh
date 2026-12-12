#!/usr/bin/env bash
# kscreenlocker-dragonfly: Arch's own kscreenlocker recipe (for the version Arch ships today)
# + the Dragonfly lock screen patch from dragonfly-kde/lockscreen. Optional package.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
source "$here/../source.sh"
work=$(mktemp -d)
ver=$(pacman -Si kscreenlocker | awk -F': ' '/^Version/{print $2; exit}')   # e.g. 6.8.4-1
git clone -q --depth 1 --branch "$ver" https://gitlab.archlinux.org/archlinux/packaging/packages/kscreenlocker.git "$work/pkg" 2>/dev/null \
  || git clone -q --depth 1 https://gitlab.archlinux.org/archlinux/packaging/packages/kscreenlocker.git "$work/pkg"
cd "$work/pkg"
cp "$DRAGONFLY_SRC/lockscreen/kscreenlocker-dragonfly.patch" dragonfly.patch
python3 - <<'PY'
import re, os
s = open('PKGBUILD').read()
s = s.replace("pkgname=kscreenlocker\n", "pkgname=kscreenlocker-dragonfly\n_pkgname=kscreenlocker\n", 1)
s = s.replace("$pkgname-$pkgver", "$_pkgname-$pkgver")
s = re.sub(r"pkgdesc='[^']*'", "pkgdesc='KDE lock screen, Dragonfly build: face, fingerprint and password at once'", s, count=1)
s = re.sub(r"^pkgrel=(\S+)", lambda m: "pkgrel=%s.%s" % (m.group(1), os.environ.get("BUILD_NUMBER", "1")), s, count=1, flags=re.M)
s = s.replace("groups=(plasma)", 'groups=(plasma)\nprovides=("kscreenlocker=$pkgver")\nconflicts=(kscreenlocker)')
s = re.sub(r"source=\(", "source=(dragonfly.patch\n        ", s, count=1)
s = re.sub(r"sha256sums=\(", "sha256sums=('SKIP'\n            ", s, count=1)
s = s.replace("build() {", "prepare() {\n  patch -d $_pkgname-$pkgver -p1 < dragonfly.patch\n}\n\nbuild() {", 1)
open('PKGBUILD', 'w').write(s)
PY
PACKAGER="tanujp99 <tanuj.palaspagar@gmail.com>" makepkg -s --noconfirm --skippgpcheck >&2
mkdir -p "$here/../../out"; cp ./*.pkg.tar.zst "$here/../../out/"
