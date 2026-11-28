#!/bin/bash
set -euo pipefail

MOD_NAME="alarm-meme-sound"
ZIP_FILE="${MOD_NAME}.zip"
MOD_DIR="${MOD_NAME}"

cd "$(dirname "$0")"

echo "Creating ${ZIP_FILE}..."
rm -f "${ZIP_FILE}"

(cd "${MOD_DIR}" && zip -r "../${ZIP_FILE}" .)

echo "Done: ${ZIP_FILE}"
unzip -l "${ZIP_FILE}"
