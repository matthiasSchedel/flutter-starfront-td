#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
IMAGE_GEN="${CODEX_HOME:-$HOME/.codex}/skills/imagegen/scripts/image_gen.py"

cd "$ROOT_DIR"
set -a
source .env
set +a

if [[ -z "${OPENAI_API_KEY:-}" ]]; then
  echo "OPENAI_API_KEY is missing in .env"
  exit 1
fi

mkdir -p tmp/imagegen assets/sprites assets/ui

sprites_tmp="tmp/imagegen/sprites_batch.jsonl"
ui_tmp="tmp/imagegen/ui_batch.jsonl"
cp tool/art/specs/sprites_batch.jsonl "$sprites_tmp"
cp tool/art/specs/ui_batch.jsonl "$ui_tmp"

uv run --with openai --with pillow python3 "$IMAGE_GEN" generate-batch \
  --input "$sprites_tmp" \
  --out-dir assets/sprites \
  --concurrency 3 \
  --quality medium \
  --force

uv run --with openai --with pillow python3 "$IMAGE_GEN" generate-batch \
  --input "$ui_tmp" \
  --out-dir assets/ui \
  --concurrency 3 \
  --quality medium \
  --force

rm -f "$sprites_tmp" "$ui_tmp"
