# nicermd/homebrew-tap

Homebrew tap for the [Nicer.md](https://nicer.md) macOS desktop app.

## Install

```sh
brew install --cask nicermd/tap/nicermd
```

That's it. Brew will fetch the latest DMG, verify the checksum,
mount, and install `Nicer.md.app` to `/Applications`.

### First-run note

The current build is **unsigned** (signed builds are gated on an
Apple Developer Program enrollment we haven't done yet). On first
launch macOS will block the app with a Gatekeeper warning. To open:

1. Find `Nicer.md` in `/Applications` (Finder → Applications).
2. **Right-click → Open** (not double-click).
3. Click **Open** in the prompt.

After the first time, normal double-click works. Or run:

```sh
xattr -dr com.apple.quarantine /Applications/Nicer.md.app
```

to clear the quarantine flag and skip the prompt entirely.

## Update

```sh
brew upgrade --cask nicermd
```

Or `brew update && brew upgrade --cask` for everything.

## Uninstall

```sh
brew uninstall --cask nicermd
brew uninstall --cask --zap nicermd   # …plus app data (preferences, caches)
```

## What this tap is

A **third-party Homebrew tap** — a public GitHub repo that
Homebrew can consume directly. It's not part of the official
`homebrew/homebrew-cask`; getting in there requires Apple-signed
binaries, which is on the backlog.

If you'd rather skip Homebrew entirely, the DMG is at the latest
[GitHub release](https://github.com/nicermd/nicermd/releases/latest).

## Source

The app itself lives at [nicermd/nicermd](https://github.com/nicermd/nicermd).
This repo only holds the cask formula (`Casks/nicermd.rb`).
