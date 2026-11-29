
#!/usr/bin/env bash

set -euo pipefail

# Default model
DEFAULT_URL='https://us.aws.cdn.hf.co/xet-bridge-us/6635c9ec14662254a9163956/ca80d58ff38b182ac1beefbb1ea38918daea6340b2039824f7ec7ed9a20165fc?response-content-disposition=attachment%3B+filename*%3DUTF-8%27%27whisper-large-v3-q8_0.gguf'

DEFAULT_FILE="whisper-large-v3-q8_0.gguf"

# Use alternative URL if provided
MODEL_URL="${1:-$DEFAULT_URL}"

# Determine output filename
if [[ -n "${1:-}" ]]; then
    MODEL_FILE="$(basename "${MODEL_URL%%\?*}")"
else
    MODEL_FILE="$DEFAULT_FILE"
fi

echo "Downloading model: $MODEL_FILE"

curl -L --fail --progress-bar \
    "$MODEL_URL" \
    -o "$MODEL_FILE"

echo "Download completed: $MODEL_FILE"

