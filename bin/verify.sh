#!/bin/sh


SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
ROOT_DIR=$(cd "$SCRIPT_DIR/.." && pwd)

if ! command -v jq >/dev/null 2>&1; then
  echo "jq is not installed. Please install it like: sudo apt install jq" >&2
  exit 1
fi

ARDUINO_JSON="$ROOT_DIR/.vscode/arduino.json"
if [ ! -f "$ARDUINO_JSON" ]; then
  echo "$ARDUINO_JSON not found. Please create the file with a valid 'fqbn' entry." >&2
  exit 1
fi

FQBN=$(jq -r '.board' "$ARDUINO_JSON")
if [ $? -ne 0 ]; then
  exit 1
fi
echo "Compiling with FQBN: $FQBN"

INO_FILE="$(basename "$ROOT_DIR").ino"
echo "Using sketch file: $INO_FILE"

arduino-cli compile --fqbn "$FQBN" --build-path "$ROOT_DIR/Build" --verbose "$ROOT_DIR/$INO_FILE"
# arduino-cli compile --fqbn "$FQBN" --build-path "$ROOT_DIR/Build" "$ROOT_DIR/$INO_FILE"
