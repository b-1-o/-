#!/bin/bash
set -euo pipefail

say() { printf '\n\033[1;31m[B1O Bridge]\033[0m %s\n' "$*"; }
fail() { say "$*"; read -r -p 'Press Enter to close…'; exit 1; }

command -v brew >/dev/null 2>&1 || fail "Homebrew is required. Install Homebrew first, then run this installer again."
brew install node libimobiledevice
brew upgrade ideviceinstaller || brew install ideviceinstaller
NODE_BIN="$(command -v node)"
APP_DIR="$HOME/Library/Application Support/B1O Bridge"
AGENT_DIR="$HOME/Library/LaunchAgents"
PLIST="$AGENT_DIR/com.b1o.bridge.plist"
mkdir -p "$APP_DIR" "$AGENT_DIR"
curl --fail --location --silent --show-error \
  "https://raw.githubusercontent.com/b-1-o/-/main/bridge/bridge.mjs" \
  -o "$APP_DIR/bridge.mjs"
chmod 600 "$APP_DIR/bridge.mjs"

cat > "$PLIST" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>com.b1o.bridge</string>
  <key>ProgramArguments</key><array><string>$NODE_BIN</string><string>$APP_DIR/bridge.mjs</string></array>
  <key>EnvironmentVariables</key><dict><key>PATH</key><string>/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin</string></dict>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
  <key>StandardOutPath</key><string>$HOME/Library/Logs/b1o-bridge.log</string>
  <key>StandardErrorPath</key><string>$HOME/Library/Logs/b1o-bridge-error.log</string>
</dict></plist>
PLIST

launchctl bootout "gui/$(id -u)" "$PLIST" >/dev/null 2>&1 || true
launchctl bootstrap "gui/$(id -u)" "$PLIST"
launchctl kickstart -k "gui/$(id -u)/com.b1o.bridge"
say "Installed and started. Open https://b-1-o.github.io/-/ and connect one unlocked iPhone by USB."
read -r -p 'Press Enter to close…'
