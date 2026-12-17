#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

APP_DIR="$HOME/mcxboxbroadcast"
JAR="$APP_DIR/MCXboxBroadcastStandalone.jar"
RELEASE_URL="https://github.com/MCXboxBroadcast/Broadcaster/releases/latest/download/MCXboxBroadcastStandalone.jar"

mkdir -p "$APP_DIR"
cd "$APP_DIR"

if ! command -v java >/dev/null 2>&1; then
  echo "Java is missing. In Termux, run: pkg install openjdk-21"
  exit 1
fi

JAVA_VERSION="$(java -version 2>&1 | head -n 1)"
echo "Using $JAVA_VERSION"

if [ ! -f "$JAR" ]; then
  if ! command -v curl >/dev/null 2>&1; then
    echo "curl is missing. Run: pkg install curl"
    exit 1
  fi
  echo "Downloading the official MCXboxBroadcast standalone release..."
  curl -fL "$RELEASE_URL" -o "$JAR"
fi

echo "Starting MCXboxBroadcast. On first run, follow the Microsoft device-login prompt."
exec java -jar "$JAR"
