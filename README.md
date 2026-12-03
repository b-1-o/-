# B1O // Installer

A terminal-style installer for the Rubygram and Biogram iOS builds, introduced by the original animated Crimson Eye portal.

## Live site

https://b-1-o.github.io/-/

## Install a mod

1. Install B1O Bridge for Windows, Linux, or macOS from the website.
2. Start Bridge, connect one iPhone by USB, unlock it, and tap **Trust This Computer** on the phone.
3. Press **CONNECT BRIDGE** on the website and allow the browser's Loopback / Apps on device permission when prompted.
4. Select Rubygram or Biogram and press **EXECUTE**.
5. B1O Bridge downloads the latest matching IPA from the project's public GitHub Releases, checks its file size and SHA-256 digest when available, and installs it over USB.

Direct IPA downloads remain available as a fallback.

## B1O Bridge

The desktop companion listens only on `127.0.0.1:38172`. It accepts browser requests only from the B1O Pages origin and exposes a narrow API for device status and installing the two allow-listed apps. It does not provide a terminal, arbitrary command execution, or filesystem access to the website.

- `bridge/bridge.mjs` — local device detector and installer service.
- `bridge/install-linux.sh` — Linux installer (including CachyOS / Arch).
- `bridge/install-macos.command` — macOS installer (Homebrew required).
- `bridge/windows/` — Windows x64 packaging, launcher, and third-party notices.
- `.github/workflows/bridge-windows.yml` — builds and publishes `B1O-Bridge-Setup.exe`.

Windows requires Apple Devices or Apple Mobile Device Support for USB pairing. The browser's Loopback / Apps on device permission must be allowed on the first connection.

## Crimson Eye and terminal UI

The original spherical ASCII eye renderer and its animation code are unchanged. The installer beneath it uses a compact Linux-terminal style. The iPhone preview is a live, rotating 3D ASCII model: drag to rotate, scroll to zoom, and double-click to reset.