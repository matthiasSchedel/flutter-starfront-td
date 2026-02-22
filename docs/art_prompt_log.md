# Art Prompt Log

## Tooling
- CLI: `/Users/matthiasschedel/.codex/skills/imagegen/scripts/image_gen.py`
- Runner: `uv run --with openai --with pillow python3`
- Batch specs:
  - `tool/art/specs/sprites_batch.jsonl`
  - `tool/art/specs/ui_batch.jsonl`

## Generation Settings
- Model: default (`gpt-image-1.5`)
- Output: `png`
- Background: `transparent`
- Quality: `medium`
- Concurrency: `3`

## Output Directories
- Gameplay sprites: `assets/sprites/`
- UI and portraits: `assets/ui/`
