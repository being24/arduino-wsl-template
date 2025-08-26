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

PORT=$(jq -r '.port' "$ARDUINO_JSON")
if [ -z "$PORT" ] || [ "$PORT" = "null" ]; then
  echo "Port not specified in $ARDUINO_JSON. Please add a valid 'port' entry." >&2
  exit 1
fi
echo "Using port: $PORT"

INO_FILE="$(basename "$ROOT_DIR").ino"
echo "Uploading with FQBN: $FQBN, sketch: $INO_FILE"

arduino-cli compile --fqbn "$FQBN" --build-path "$ROOT_DIR/Build" --upload --port "$PORT" --verbose "$ROOT_DIR/$INO_FILE"
# arduino-cli compile --fqbn "$FQBN" --build-path "$ROOT_DIR/Build" --upload --port "$PORT" "$ROOT_DIR/$INO_FILE"