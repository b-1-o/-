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

## Linux (CachyOS / Arch)

Download `install-linux.sh` from the B1O website and run:

```bash
bash ~/Downloads/B1O-Bridge-Linux.sh
```

The installer sets up Node.js and iPhone communication tools, builds the upstream `ideviceinstaller` utility when needed, installs the local bridge, and enables a per-user systemd service.

## macOS

Download `install-macos.command` and open it. Homebrew is required; the script installs Node.js and the upstream libimobiledevice tools, then registers a per-user LaunchAgent.

## Windows

The Windows installer is not included in this first build. It will be added after the USB driver and packaging path is tested end to end.

## Browser API

- `GET /v1/status`
- `POST /v1/install` with `{"app":"rubygram"}` or `{"app":"biogram"}` and the `X-B1O-Bridge: 1` header.

The service binds to loopback only. CORS is allow-listed to the B1O Pages origin and local development origins.
