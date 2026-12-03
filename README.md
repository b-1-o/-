# B1O Installer

A minimal installer for the Rubygram and Biogram iOS builds, wrapped in the original Crimson Eye intro.

## Live site

https://b-1-o.github.io/-/

## Install a mod

1. Download and install **B1O Bridge** for Linux or macOS from the website.
2. Connect one iPhone by USB, unlock it, and tap **Trust This Computer** on the phone.
3. Open the website. It detects the local Bridge and shows the connected iPhone.
4. Select **Rubygram** or **Biogram**, then press **Install**.
5. The Bridge downloads the latest matching IPA from the project's public GitHub Releases, verifies the file size and SHA-256 digest when present, and installs it over USB.

A direct IPA download remains available as a fallback.

## B1O Bridge

The desktop companion listens only on `127.0.0.1:38172`. It accepts browser requests only from the B1O Pages origin and exposes a narrow API for device status and installing the two allow-listed apps. It does not provide a terminal, arbitrary command execution, or filesystem access to the website.

- `bridge/bridge.mjs` — local device detector and installer service.
- `bridge/install-linux.sh` — Linux installer (including CachyOS / Arch).
- `bridge/install-macos.command` — macOS installer (Homebrew required).
- `bridge/README.md` — setup details and API notes.

Windows packaging is not included in this first release.

## Crimson Eye

The original spherical ASCII eye renderer and its animation code are kept intact. Only the visible text overlays and the old development workspace were removed/replaced by the installer interface.
