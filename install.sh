#!/usr/bin/env bash
# LinkedInPark one-line installer.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/NirvanaGuha/LinkedInPark/main/install.sh | bash
#
# Env vars:
#   LINKEDINPARK_REPO   override the GitHub repo (default: NirvanaGuha/LinkedInPark)
#   LINKEDINPARK_AI     claude | cursor | windsurf | codex (default: claude)
#   LINKEDINPARK_SCOPE  home | local (default: home; local installs to ./<ai>/skills/linkedinpark)
#   LINKEDINPARK_REF    git ref to install (default: latest release, falls back to main)
#   (The pre-v2.0 THOTH_* names still work as fallbacks.)
#
# No Node required. Uses curl + tar only.

set -euo pipefail

REPO="${LINKEDINPARK_REPO:-${THOTH_REPO:-NirvanaGuha/LinkedInPark}}"
AI="${LINKEDINPARK_AI:-${THOTH_AI:-claude}}"
SCOPE="${LINKEDINPARK_SCOPE:-${THOTH_SCOPE:-home}}"
REF="${LINKEDINPARK_REF:-${THOTH_REF:-}}"

case "$AI" in
  claude)   AI_DIR=".claude/skills" ;;
  cursor)   AI_DIR=".cursor/skills" ;;
  windsurf) AI_DIR=".windsurf/skills" ;;
  codex)    AI_DIR=".codex/skills" ;;
  *) echo "Unknown LINKEDINPARK_AI=$AI — supported: claude, cursor, windsurf, codex" >&2; exit 1 ;;
esac

if [ "$SCOPE" = "local" ]; then
  ROOT="$PWD"
else
  ROOT="$HOME"
fi

TARGET="$ROOT/$AI_DIR/linkedinpark"
# Before v2.0 the skill was called Thoth and installed to <ai>/skills/thoth.
OLD_TARGET="$ROOT/$AI_DIR/thoth"

# Pick the ref.
if [ -z "$REF" ]; then
  LATEST=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
    | sed -n 's/.*"tag_name":[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1 || true)
  REF="${LATEST:-main}"
fi

echo "LinkedInPark installer"
echo "  repo:   $REPO"
echo "  ref:    $REF"
echo "  target: $TARGET"
echo

NEW_DATA_ROOT="$HOME/.linkedinpark"
OLD_DATA_ROOT="$HOME/.thoth"

# Pre-install 1: the Thoth → LinkedInPark rename (v2.0). Persona data used to
# live at ~/.thoth/. Move it to ~/.linkedinpark/ and leave a symlink behind so
# scripts or cron jobs that still read ~/.thoth keep working.
if [ -d "$OLD_DATA_ROOT" ] && [ ! -L "$OLD_DATA_ROOT" ] && [ ! -e "$NEW_DATA_ROOT" ]; then
  echo "  found Thoth persona data at $OLD_DATA_ROOT"
  mv "$OLD_DATA_ROOT" "$NEW_DATA_ROOT"
  ln -s "$NEW_DATA_ROOT" "$OLD_DATA_ROOT"
  echo "  ✓ moved to $NEW_DATA_ROOT (left a symlink at $OLD_DATA_ROOT)."
  echo
fi

# Pre-install 2: rescue v1.0.x persona data kept inside the skill folder.
# v1.1+ stores persona data outside the skill folder, but v1.0 kept it at
# <skill>/personas/. A reinstall would destroy it — so move it out first.
for SKILL_DIR in "$OLD_TARGET" "$TARGET"; do
  LEGACY_PERSONAS="$SKILL_DIR/personas"
  [ -d "$LEGACY_PERSONAS" ] || continue
  HAS_USER_DATA=0
  for entry in "$LEGACY_PERSONAS"/*/; do
    [ -d "$entry" ] && HAS_USER_DATA=1 && break
  done
  if [ "$HAS_USER_DATA" = "1" ] && [ ! -d "$NEW_DATA_ROOT/personas" ]; then
    echo "  found legacy persona data at $LEGACY_PERSONAS"
    echo "  migrating to $NEW_DATA_ROOT/personas/ before reinstall…"
    mkdir -p "$NEW_DATA_ROOT"
    mv "$LEGACY_PERSONAS" "$NEW_DATA_ROOT/personas"
    echo "  ✓ migrated."
    echo
  fi
done

if [ -d "$TARGET" ]; then
  echo "  $TARGET already exists."
  echo "  Remove it first, or set LINKEDINPARK_SCOPE=local for a project-local install."
  exit 1
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# Fetch + extract only the skill/ subfolder.
if [[ "$REF" =~ ^v ]] || [ "$REF" != "main" ]; then
  URL="https://codeload.github.com/$REPO/tar.gz/refs/tags/$REF"
else
  URL="https://codeload.github.com/$REPO/tar.gz/refs/heads/$REF"
fi

echo "  fetching $URL"
curl -fsSL "$URL" | tar -xz -C "$TMP"

# The tarball top-level dir is "<user>-<repo>-<sha>". Find it.
TOP=$(ls "$TMP" | head -n1)
if [ ! -d "$TMP/$TOP/skill" ]; then
  echo "  expected skill/ folder inside tarball — aborting."
  exit 1
fi

mkdir -p "$(dirname "$TARGET")"
cp -R "$TMP/$TOP/skill" "$TARGET"

# Remove the old Thoth skill folder (code only — persona data was moved out
# above), so two copies of the skill don't both answer LinkedIn requests.
if [ -d "$OLD_TARGET" ] && [ ! -d "$OLD_TARGET/personas" -o -z "$(find "$OLD_TARGET/personas" -mindepth 1 -type d -print -quit 2>/dev/null)" ]; then
  rm -rf "$OLD_TARGET"
  echo "  ✓ removed the old Thoth install at $OLD_TARGET"
fi

cat <<EOF

  ✓ Installed LinkedInPark to $TARGET

Formerly Thoth — /thoth still works as an alias.

Quick start — in Claude, type:
  /linkedinpark <your-name>      activate / create your persona
  /linkedinpark onboard          run the 20-min interview
  /linkedinpark                  generate your first post
  /linkedinpark help             full command list

Docs: https://github.com/$REPO
EOF
