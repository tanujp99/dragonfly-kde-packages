#!/usr/bin/env bash
# Everything our builds follow, one "name version" per line. Any change triggers a rebuild.
for p in kscreenlocker kwin kdecoration libplasma plasma-workspace; do
  echo "$p $(pacman -Si $p | awk -F': ' '/^Version/{print $2; exit}')"
done
echo "dragonfly-kde $(git ls-remote https://github.com/tanujp99/dragonfly-kde.git HEAD | cut -c1-12)"
