#!/usr/bin/env bash
# dragonfly-kde from a dragonfly-kde checkout (local DRAGONFLY_SRC, or a fresh clone from GitHub).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
source "$here/../source.sh"
work=$(mktemp -d); cp "$here/PKGBUILD" "$work/"; cd "$work"
sed -i "s/^pkgrel=.*/pkgrel=${BUILD_NUMBER:-1}/" PKGBUILD
PACKAGER="tanujp99 <tanuj.palaspagar@gmail.com>" makepkg -s --noconfirm >&2
mkdir -p "$here/../../out"; cp ./*.pkg.tar.zst "$here/../../out/"
