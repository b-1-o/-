#!/usr/bin/env bash
set -euo pipefail

APP_DIR="$HOME/.local/share/b1o-bridge"
SERVICE_DIR="$HOME/.config/systemd/user"
BRIDGE_URL="https://raw.githubusercontent.com/b-1-o/-/main/bridge/bridge.mjs"

say() { printf '\n\033[1;31m[B1O Bridge]\033[0m %s\n' "$*"; }
fail() { say "$*"; exit 1; }

if command -v pacman >/dev/null 2>&1; then
  say "Checking Linux USB and build tools…"
  sudo pacman -S --needed nodejs git base-devel pkgconf autoconf automake libtool libplist libzip libimobiledevice usbmuxd curl
elif command -v apt-get >/dev/null 2>&1; then
  say "Checking Linux USB and build tools…"
  sudo apt-get update
  sudo apt-get install -y nodejs npm git build-essential pkg-config autoconf automake libtool libplist-dev libzip-dev libimobiledevice-dev libimobiledevice-utils usbmuxd curl
elif command -v dnf >/dev/null 2>&1; then
  say "Checking Linux USB and build tools…"
  sudo dnf install -y nodejs git gcc gcc-c++ make pkgconf-pkg-config autoconf automake libtool libplist-devel libzip-devel libimobiledevice-devel usbmuxd curl
else
  command -v node >/dev/null 2>&1 || fail "Install Node.js 20+ first."
  command -v curl >/dev/null 2>&1 || fail "curl is required."
fi

command -v curl >/dev/null 2>&1 || fail "curl is required to finish downloading B1O Bridge."
NODE_BIN="$(command -v node || true)"
[[ -n "$NODE_BIN" ]] || fail "Node.js was not found after installation."
NODE_MAJOR="$(node -p 'Number(process.versions.node.split(".")[0])' 2>/dev/null || echo 0)"
(( NODE_MAJOR >= 20 )) || fail "Node.js 20 or newer is required. Current version: $(node --version)."

INSTALLER_VERSION="$(ideviceinstaller --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -n1 || true)"
if [[ -z "$INSTALLER_VERSION" ]] || [[ "$(printf '%s\n' "$INSTALLER_VERSION" "1.2.0" | sort -V | head -n1)" != "1.2.0" ]]; then
  say "Building the official ideviceinstaller utility…"
  TMP_BUILD="$(mktemp -d)"
  trap 'rm -rf "$TMP_BUILD"' EXIT
  git clone --depth 1 --branch 1.2.0 https://github.com/libimobiledevice/ideviceinstaller.git "$TMP_BUILD/ideviceinstaller"
  cd "$TMP_BUILD/ideviceinstaller"
  ./autogen.sh --prefix=/usr/local
  make -j"$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)"
  sudo make install
  sudo ldconfig 2>/dev/null || true
  hash -r
fi

command -v idevice_id >/dev/null 2>&1 || fail "idevice_id is missing. Install libimobiledevice and rerun this installer."
command -v ideviceinstaller >/dev/null 2>&1 || fail "ideviceinstaller could not be installed."

mkdir -p "$APP_DIR" "$SERVICE_DIR" "$HOME/.local/share/icons/hicolor/scalable/apps" "$HOME/.local/share/applications"
curl --fail --location --silent --show-error "$BRIDGE_URL" -o "$APP_DIR/bridge.mjs"
curl --fail --location --silent --show-error "https://raw.githubusercontent.com/b-1-o/-/main/bridge/b1o-bridge.svg" -o "$HOME/.local/share/icons/hicolor/scalable/apps/b1o-bridge.svg"
chmod 600 "$APP_DIR/bridge.mjs"

cat > "$APP_DIR/launch.sh" <<'LAUNCHER'
#!/usr/bin/env bash
systemctl --user start b1o-bridge.service
xdg-open "https://b-1-o.github.io/-/" >/dev/null 2>&1 || true
LAUNCHER
chmod 700 "$APP_DIR/launch.sh"

cat > "$HOME/.local/share/applications/b1o-bridge.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=B1O Bridge
Comment=Connect an iPhone and install Rubygram or Biogram
Exec=$APP_DIR/launch.sh
Icon=b1o-bridge
Terminal=false
Categories=Utility;
DESKTOP

cat > "$SERVICE_DIR/b1o-bridge.service" <<SERVICE
[Unit]
Description=B1O Bridge — local iPhone installer connection
After=default.target

[Service]
Type=simple
WorkingDirectory=%h/.local/share/b1o-bridge
ExecStart=$NODE_BIN %h/.local/share/b1o-bridge/bridge.mjs
Restart=on-failure
RestartSec=3
NoNewPrivileges=true
PrivateTmp=true
ProtectSystem=strict
ProtectHome=read-only
ReadWritePaths=%t /tmp
Environment=PATH=/usr/local/bin:/usr/bin:/bin

[Install]
WantedBy=default.target
SERVICE

systemctl --user daemon-reload
systemctl --user enable --now b1o-bridge.service

say "Installed and started."
say "B1O Bridge is also available in your applications menu."
say "Open https://b-1-o.github.io/-/ and connect one unlocked iPhone by USB."
say "The Bridge runs locally on this computer and only accepts requests from the B1O installer website."
