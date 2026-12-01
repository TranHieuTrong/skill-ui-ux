#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DST_ROOT="$HOME/.gemini/config/skills"
mkdir -p "$DST_ROOT"

TMP_DIRS=()
cleanup() {
  for dir in "${TMP_DIRS[@]}"; do
    [ -n "$dir" ] && [ -d "$dir" ] && rm -rf "$dir"
  done
}
trap cleanup EXIT

usage() {
  cat <<'EOF'
Usage: bash ./install.sh [--only-master] [all | ui-ux-pro-max | knowns-ui | ui-master | ui-skills ...]

Examples:
  bash ./install.sh                   # Install ui-ux-pro-max, knowns-ui, ui-master
  bash ./install.sh ui-ux-pro-max     # Install only ui-ux-pro-max
  bash ./install.sh knowns-ui         # Install only knowns-ui
  bash ./install.sh ui-master         # Install only ui-master
  bash ./install.sh ui-skills         # Install separate sub-skills from ibelick/ui-skills
EOF
}

if ! command -v python3 >/dev/null 2>&1 && ! command -v python >/dev/null 2>&1; then
  echo "[warn] Python 3 not found in PATH; search.py in ui-ux-pro-max requires Python 3." >&2
fi

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Error: '$1' is required. $2" >&2
    exit 1
  fi
}

install_ui_ux_pro_max() {
  require_cmd npm "Install Node.js first."
  echo "[ui-ux-pro-max] Installing via ui-ux-pro-max-cli..."
  npm install -g ui-ux-pro-max-cli

  local tmp_dir
  tmp_dir="$(mktemp -d)"
  TMP_DIRS+=("$tmp_dir")
  (cd "$tmp_dir" && uipro init --ai antigravity)

  local src_dir=""
  for candidate in \
    "$tmp_dir/.agents/skills/ui-ux-pro-max" \
    "$tmp_dir/.agent/skills/ui-ux-pro-max"; do
    if [ -f "$candidate/SKILL.md" ]; then
      src_dir="$candidate"
      break
    fi
  done
  if [ -z "$src_dir" ]; then
    local found
    found="$(find "$tmp_dir" -name "SKILL.md" -print -quit)"
    [ -n "$found" ] && src_dir="$(dirname "$found")"
  fi
  if [ -z "$src_dir" ]; then
    echo "Error: Could not locate ui-ux-pro-max SKILL.md." >&2
    exit 1
  fi

  rm -rf "$DST_ROOT/ui-ux-pro-max"
  cp -R "$src_dir" "$DST_ROOT/ui-ux-pro-max"

  awk -v target="$DST_ROOT/ui-ux-pro-max" '
    { gsub(/\.agents?\/skills\/ui-ux-pro-max/, target); print }
  ' "$DST_ROOT/ui-ux-pro-max/SKILL.md" > "$DST_ROOT/ui-ux-pro-max/SKILL.md.tmp"
  mv "$DST_ROOT/ui-ux-pro-max/SKILL.md.tmp" "$DST_ROOT/ui-ux-pro-max/SKILL.md"
}

install_knowns_ui() {
  require_cmd npx "Install Node.js first."
  echo "[knowns-ui] Installing via npx knowns-ui@latest skill..."
  local tmp_dir
  tmp_dir="$(mktemp -d)"
  TMP_DIRS+=("$tmp_dir")
  (cd "$tmp_dir" && npx -y knowns-ui@latest skill)

  local found
  found="$(find "$tmp_dir" -name "SKILL.md" -print -quit)"
  if [ -z "$found" ]; then
    echo "Error: Could not locate knowns-ui SKILL.md." >&2
    exit 1
  fi

  rm -rf "$DST_ROOT/knowns-ui"
  cp -R "$(dirname "$found")" "$DST_ROOT/knowns-ui"
}

install_ui_master() {
  echo "[ui-master] Syncing from repo..."
  local src_dir="$SCRIPT_DIR/skills/ui-master"
  if [ ! -f "$src_dir/SKILL.md" ]; then
    echo "Error: Missing repo skill source at $src_dir" >&2
    exit 1
  fi

  rm -rf "$DST_ROOT/ui-master"
  cp -R "$src_dir" "$DST_ROOT/ui-master"

  awk -v root="$DST_ROOT" '
    { gsub(/~\/\.gemini\/config\/skills/, root); print }
  ' "$DST_ROOT/ui-master/SKILL.md" > "$DST_ROOT/ui-master/SKILL.md.tmp"
  mv "$DST_ROOT/ui-master/SKILL.md.tmp" "$DST_ROOT/ui-master/SKILL.md"
}

install_ui_skills() {
  require_cmd git "Install Git first."
  echo "[ui-skills] Installing individual sub-skills from ibelick/ui-skills..."
  local tmp_dir
  tmp_dir="$(mktemp -d)"
  TMP_DIRS+=("$tmp_dir")
  git clone --depth 1 https://github.com/ibelick/ui-skills.git "$tmp_dir"

  local found_any=0
  while IFS= read -r -d '' file; do
    found_any=1
    local dir_path dir_name
    dir_path="$(dirname "$file")"
    dir_name="$(basename "$dir_path")"
    rm -rf "$DST_ROOT/$dir_name"
    cp -R "$dir_path" "$DST_ROOT/$dir_name"
  done < <(find "$tmp_dir" -type f -name "SKILL.md" ! -path "*/.git/*" ! -path "*/node_modules/*" -print0)

  if [ "$found_any" -eq 0 ]; then
    echo "Error: No SKILL.md found in ibelick/ui-skills." >&2
    exit 1
  fi
}

TARGETS=()
ONLY_MASTER=0
INCLUDE_ALL=0

if [ "$#" -eq 0 ]; then
  INCLUDE_ALL=1
else
  for arg in "$@"; do
    case "$arg" in
      --only-master) ONLY_MASTER=1 ;;
      -h|--help)
        usage
        exit 0
        ;;
      all) INCLUDE_ALL=1 ;;
      ui-ux-pro-max|knowns-ui|ui-master|ui-skills)
        TARGETS+=("$arg")
        ;;
      *)
        echo "Unknown option or target: $arg" >&2
        usage >&2
        exit 1
        ;;
    esac
  done
fi

SELECTED=()
add_unique() {
  local item="$1"
  local existing
  for existing in "${SELECTED[@]+"${SELECTED[@]}"}"; do
    [ "$existing" = "$item" ] && return 0
  done
  SELECTED+=("$item")
}

if [ "$ONLY_MASTER" -eq 1 ]; then
  add_unique "ui-master"
else
  if [ "$INCLUDE_ALL" -eq 1 ]; then
    add_unique "ui-ux-pro-max"
    add_unique "knowns-ui"
    add_unique "ui-master"
  fi
  for t in "${TARGETS[@]+"${TARGETS[@]}"}"; do
    add_unique "$t"
  done
fi

for item in "${SELECTED[@]}"; do
  case "$item" in
    ui-ux-pro-max) install_ui_ux_pro_max ;;
    knowns-ui)     install_knowns_ui ;;
    ui-master)     install_ui_master ;;
    ui-skills)     install_ui_skills ;;
  esac
done

echo ""
echo "Installed global skills in $DST_ROOT:"
for dir in "$DST_ROOT"/*/; do
  [ -f "${dir}SKILL.md" ] && echo " - /$(basename "$dir")"
done
echo ""
echo "Done. Open a new chat in Antigravity to use your skills."
