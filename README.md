# dragonfly-packages

Auto-built Arch packages for the Dragonfly desktop (KDE Plasma). Every 6 hours a GitHub Action checks the
version Arch ships of each package we follow; when it changes, it rebuilds ours from Arch's own recipe plus
our patch, signs it, and publishes it as a pacman repository in this repo's `repo` release.

| Package | Replaces | What's different |
|---|---|---|
| `kscreenlocker-dragonfly` | `kscreenlocker` | Face (Howdy, `kde-face` PAM service) runs alongside password and fingerprint; fingerprint and face keep listening while the lock screen is faded. Opt-in: `kscreenlockerrc [Authenticators] FaceAlongside=true`. |

## Use
```
sudo pacman-key --add <(curl -sL https://github.com/tanujp99/dragonfly-packages/releases/download/repo/dragonfly-packages.asc)
sudo pacman-key --lsign-key <key id>
```
Then in `/etc/pacman.conf`, above `[core]`:
```
[dragonfly]
Server = https://github.com/tanujp99/dragonfly-packages/releases/download/repo
```

If a patch no longer applies to a new upstream release, the build fails and you keep the last working version.

Licenses: patches and builds follow the upstream KDE licenses (LGPL/GPL). Upstream code © KDE contributors.
