#!/usr/bin/env bash
# Arch version of each upstream package we follow, one "name version" per line.
for p in kscreenlocker; do echo "$p $(pacman -Si $p | awk -F': ' '/^Version/{print $2; exit}')"; done
