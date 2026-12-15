#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$SCRIPT_DIR/.env" ]; then
  export $(grep -v '^#' "$SCRIPT_DIR/.env" | xargs)
fi

echo "さくらインターネットサーバーへアップロード中..."
curl --ssl-reqd --ftp-create-dirs -u "${DEPLOY_USER}:${DEPLOY_PASS}" \
  -T "$SCRIPT_DIR/index.html" \
  "ftp://${DEPLOY_HOST}${DEPLOY_PATH}index.html"

if [ -f "$SCRIPT_DIR/sw.js" ]; then
  curl --ssl-reqd --ftp-create-dirs -u "${DEPLOY_USER}:${DEPLOY_PASS}" \
    -T "$SCRIPT_DIR/sw.js" \
    "ftp://${DEPLOY_HOST}${DEPLOY_PATH}sw.js"
fi

if [ -f "$SCRIPT_DIR/manifest.webmanifest" ]; then
  curl --ssl-reqd --ftp-create-dirs -u "${DEPLOY_USER}:${DEPLOY_PASS}" \
    -T "$SCRIPT_DIR/manifest.webmanifest" \
    "ftp://${DEPLOY_HOST}${DEPLOY_PATH}manifest.webmanifest"
fi

for icon_file in favicon.svg favicon-32x32.png apple-touch-icon.png icon-192.png icon-512.png; do
  if [ -f "$SCRIPT_DIR/icons/$icon_file" ]; then
    curl --ssl-reqd --ftp-create-dirs -u "${DEPLOY_USER}:${DEPLOY_PASS}" \
      -T "$SCRIPT_DIR/icons/$icon_file" \
      "ftp://${DEPLOY_HOST}${DEPLOY_PATH}icons/$icon_file"
  fi
done

if [ -f "$SCRIPT_DIR/qr-code.png" ]; then
  curl --ssl-reqd --ftp-create-dirs -u "${DEPLOY_USER}:${DEPLOY_PASS}" \
    -T "$SCRIPT_DIR/qr-code.png" \
    "ftp://${DEPLOY_HOST}${DEPLOY_PATH}qr.png"
fi

if [ -f "$SCRIPT_DIR/qr-code.svg" ]; then
  curl --ssl-reqd --ftp-create-dirs -u "${DEPLOY_USER}:${DEPLOY_PASS}" \
    -T "$SCRIPT_DIR/qr-code.svg" \
    "ftp://${DEPLOY_HOST}${DEPLOY_PATH}qr.svg"
fi

echo "デプロイ完了: https://www.lyt.jp/otoloop/ (https://${DEPLOY_HOST}/otoloop/)"
