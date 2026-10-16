#!/usr/bin/env bash
# 本地预览：优先使用仓库内自带的 hugo，其次使用系统 hugo
set -euo pipefail
cd "$(dirname "$0")"

if [ -x ".tools/pkg/Payload/hugo" ]; then
  HUGO=".tools/pkg/Payload/hugo"
elif command -v hugo >/dev/null 2>&1; then
  HUGO="hugo"
else
  echo "未找到 hugo。请执行 brew install hugo，或把 hugo 放到 .tools/pkg/Payload/hugo" >&2
  exit 1
fi

echo "使用: $("$HUGO" version)"
exec "$HUGO" server -D --bind 127.0.0.1 --port "${PORT:-1313}" "$@"
