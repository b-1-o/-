# B1O Bridge

B1O Bridge is a small local companion for the B1O Installer website. It detects one trusted iPhone over USB and installs only the selected public Rubygram or Biogram IPA release.

## What it does

- Listens only on `127.0.0.1:38172` (not on the LAN).
- Accepts browser requests only from `https://b-1-o.github.io`.
- Exposes a read-only device status endpoint and one restricted install action.
- Downloads IPA files only from the fixed public `b-1-o/Rubygram` and `b-1-o/Biogram` GitHub release repositories.
- Checks the advertised file size and SHA-256 digest when GitHub provides one.
- Installs through `ideviceinstaller`; temporary IPA files are deleted after the operation.
- Does not expose a terminal, filesystem browser, arbitrary URL download, or arbitrary command endpoint.

## Windows 10 / 11 (x64)

Download **B1O-Bridge-Setup.exe** from the Windows section of the website. Run the installer, leave the B1O Bridge background service enabled, and finish setup. It installs its bundled Node runtime and iPhone communication tools and can start automatically when you sign in.

**Apple Devices / Apple Mobile Device Support is also required** for USB pairing on Windows. Install Apple's device support, connect the iPhone, unlock it, and tap **Trust This Computer**. The Windows USB stack uses Apple Mobile Device Support rather than the Linux/macOS usbmuxd daemon.

## Linux (CachyOS / Arch)

Download `install-linux.sh` from the B1O website and run:

```bash
bash ~/Downloads/B1O-Bridge-Linux.sh
```

The installer sets up Node.js and the iPhone communication tools, builds the upstream `ideviceinstaller` utility when it is missing, installs the local bridge, and enables a per-user systemd service.

## macOS

Download `install-macos.command` and open it. Homebrew is required; the script installs Node.js and the upstream libimobiledevice tools, then registers a per-user LaunchAgent.

## First connection from the website

The B1O site connects to `127.0.0.1` so the browser can reach the local Bridge. Chromium-based browsers with Local Network Access protection may show a **Loopback / Apps on device** permission prompt. Click **CONNECT BRIDGE** on the website and allow it. This request is intentionally made from the button click, not automatically when the page loads. After permission is granted, connection state is refreshed automatically.

If permission was previously denied, open the website's Site settings and allow Loopback / local network access, then return and press **CONNECT BRIDGE** again. Firefox and Safari do not currently implement Chromium's granular Local Network Access permission flow in the same way; the browser connection may therefore be unavailable there.

## Browser API

- `GET /v1/status`
- `POST /v1/install` with `{"app":"rubygram"}` or `{"app":"biogram"}` and the `X-B1O-Bridge: 1` header.

The service binds to loopback only. CORS is allow-listed to the B1O Pages origin and local development origins.

## Windows third-party components

The Windows setup includes the official Node.js runtime (MIT) and the `libimobiledevice-suite` binary distribution. See `windows/THIRD-PARTY-NOTICES.txt` and the upstream license notices shipped in the suite.
