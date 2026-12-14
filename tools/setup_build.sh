#!/usr/bin/env bash
# Prepares a fresh container to build the decks. Run from the repo root:
#   source tools/setup_build.sh
set -e
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
pip install -q fonttools brotli matplotlib python-pptx pillow
# Instrument Sans 600 and 700 (gitignored, needed by deck-theme.json)
if [ ! -f "$REPO/deck/assets/fonts/InstrumentSans-700.ttf" ] || [ ! -f "$REPO/deck-en/assets/fonts/InstrumentSans-700.ttf" ]; then
  T="$(mktemp -d)"
  curl -sSL -o "$T/is.ttf" "https://raw.githubusercontent.com/google/fonts/main/ofl/instrumentsans/InstrumentSans%5Bwdth%2Cwght%5D.ttf"
  python3 -I -m fontTools.varLib.instancer "$T/is.ttf" wght=600 wdth=100 -o "$T/InstrumentSans-600.ttf" -q
  python3 -I -m fontTools.varLib.instancer "$T/is.ttf" wght=700 wdth=100 -o "$T/InstrumentSans-700.ttf" -q
  for d in deck deck-en; do mkdir -p "$REPO/$d/assets/fonts"; cp "$T"/InstrumentSans-6*.ttf "$T"/InstrumentSans-7*.ttf "$REPO/$d/assets/fonts/"; done
fi
# deck-build looks for sibling skills in one folder: link the plugin skills into one
SK="${TMPDIR:-/tmp}/deck-skills"; mkdir -p "$SK"
for f in /root/.claude/plugins/synced/*/*/skills/*/SKILL.md; do d="$(dirname "$f")"; ln -sfn "$d" "$SK/$(basename "$d")"; done
export DECK_SKILLS_DIR="$SK"
echo "DECK_SKILLS_DIR=$DECK_SKILLS_DIR"
ls "$SK" | grep -E "deck-build|deck-review|technical|engineering|frontend|asset" | tr '\n' ' '; echo
