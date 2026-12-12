# dragonfly-kde-packages

Packages for [Dragonfly](https://github.com/tanujp99/dragonfly-kde), a KDE Plasma 6 theme.
Arch Linux today; other distributions can be added as folders beside `arch/`.

## Arch Linux

| Package | What it is |
|---|---|
| `dragonfly-kde` | Dragonfly: window decoration, app style, Plasma style, icons, colours, global theme, launcher, desktop switcher |
| `kscreenlocker-dragonfly` | **Optional.** KDE's lock screen with face, fingerprint and password at once. Replaces `kscreenlocker`. See [lockscreen/](https://github.com/tanujp99/dragonfly-kde/tree/master/lockscreen). |

Every 6 hours a GitHub Action checks the versions Arch ships of the KDE parts these follow (kscreenlocker, kwin,
kdecoration, libplasma, plasma-workspace) and the latest dragonfly-kde commit. When anything changed it rebuilds,
signs, and publishes the pacman repository in this repo's `repo` release. If a build fails you keep the last good version.

```bash
curl -sL https://github.com/tanujp99/dragonfly-kde-packages/releases/download/repo/dragonfly-kde.asc | sudo pacman-key --add -
sudo pacman-key --lsign-key C63EFE688ECE85399F9D7B2EECB4C552B30F22A0
```
Add to `/etc/pacman.conf`:
```ini
[dragonfly-kde]
Server = https://github.com/tanujp99/dragonfly-kde-packages/releases/download/repo
```
Then `sudo pacman -Syu dragonfly-kde` (and optionally `kscreenlocker-dragonfly`).

## Layout
- `arch/<package>/`: build recipe per package
- `arch/upstream-versions.sh`: what triggers a rebuild
- `arch/source.sh`: fetches the dragonfly-kde source

Licences follow upstream (KDE code is GPL/LGPL).
