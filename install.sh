#!/usr/bin/env bash
# locomo.skill-dev cross-host installer & updater (Linux / macOS / WSL2 / Git Bash)
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="locomo-skill-dev"
UPDATE_MODE=0
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --update) UPDATE_MODE=1 ;;
    --dry-run) DRY_RUN=1 ;;
    -h|--help)
      echo "Usage: ./install.sh [--update] [--dry-run]"
      exit 0
      ;;
  esac
done

if [ "$UPDATE_MODE" -eq 1 ] && [ -d "$REPO_DIR/.git" ] && [ "$DRY_RUN" -eq 0 ]; then
  echo "[locomo-skill-dev] Pulling latest changes..."
  git -C "$REPO_DIR" pull --ff-only || echo "[WARN] git pull skipped (offline or dirty tree)."
fi

OS_NAME="$(uname -s)"
IS_WSL=0
if [ "$OS_NAME" = "Linux" ] && { [ -n "${WSL_DISTRO_NAME:-}" ] || grep -qi "microsoft" /proc/version 2>/dev/null; }; then
  IS_WSL=1
fi

SSOT_HOME="$HOME/.locomo.agent"
SKILL_DEST="$SSOT_HOME/skills/library/$SKILL_NAME"

echo "[locomo-skill-dev] OS=$OS_NAME | WSL2=$IS_WSL | SSoT=$SSOT_HOME"

if [ "$DRY_RUN" -eq 0 ]; then
  mkdir -p "$SKILL_DEST"
  cp -a "$REPO_DIR/." "$SKILL_DEST/"
  rm -rf "$SKILL_DEST/.git"
fi

link_skill_dir() {
  local target_root="$1"
  [ -d "$(dirname "$target_root")" ] || return 0
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "  [DRY-RUN] Link $target_root/$SKILL_NAME -> $SKILL_DEST"
    return 0
  fi
  mkdir -p "$target_root"
  ln -sfn "$SKILL_DEST" "$target_root/$SKILL_NAME"
  echo "  [LINKED] $target_root/$SKILL_NAME"
}

for root in \
  "$HOME/.agents/skills" \
  "$HOME/.claude/skills" \
  "$HOME/.cursor/skills" \
  "$HOME/.codex/skills" \
  "$HOME/.gemini/config/skills" \
  "$HOME/.config/opencode/skills"; do
  link_skill_dir "$root"
done

inject_anchor() {
  local file="$1"
  [ -d "$(dirname "$file")" ] || return 0
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "  [DRY-RUN] Anchor -> $file"
    return 0
  fi
  local start="<!-- LOCOMO:ANCHOR:START -->"
  local end="<!-- LOCOMO:ANCHOR:END -->"
  local block
  block="$(cat <<EOF
$start
## Locomo.Skill-Dev Global Anchor (v12.5)
- Always follow skill \`locomo-skill-dev\` when a workspace contains \`.locomo\`.
- Boot order: Gateway \`http://127.0.0.1:8000/memory/cortex?project_code=<code>\` (DEV \`:8100\`, separate tokens) -> fallback \`~/.locomo.agent/docs/<code>/\` -> sandbox fallback \`.docs/.locomo/\`.
- Workspace contract: dot-prefixed folders only (\`.locomo\`, \`.agents/\`, \`.docs/\`, \`.db-migrations/\`, \`.reports/\`, \`.scratch/\`, \`.locomo-cache/\`).
- On-demand commands (offline-first): \`locomo help\`, \`locomo docs [topic]\`, \`locomo skills [query]\`, \`locomo bootcheck\`.
$end
EOF
)"
  if [ -f "$file" ]; then
    python3 -c '
import sys
from pathlib import Path
p, s, e, b = Path(sys.argv[1]), sys.argv[2], sys.argv[3], sys.argv[4]
t = p.read_text(encoding="utf-8", errors="ignore")
if s in t and e in t:
    pre = t.split(s, 1)[0].rstrip()
    post = t.split(e, 1)[1].lstrip()
    out = "\n\n".join([x for x in (pre, b.strip(), post) if x]) + "\n"
else:
    out = t.rstrip() + "\n\n" + b.strip() + "\n"
p.write_text(out, encoding="utf-8")
' "$file" "$start" "$end" "$block"
  else
    printf "%s\n" "$block" > "$file"
  fi
  echo "  [ANCHOR] $file"
}

for anchor_file in \
  "$HOME/.gemini/GEMINI.md" \
  "$HOME/.claude/CLAUDE.md" \
  "$HOME/.codex/AGENTS.md" \
  "$HOME/.config/opencode/AGENTS.md"; do
  inject_anchor "$anchor_file"
done

# Mirror to Windows if running in WSL2 and matching user home exists
if [ "$IS_WSL" -eq 1 ] && [ "${LOCOMO_SKIP_WIN_MIRROR:-0}" -ne 1 ]; then
  WIN_USER_HOME="/mnt/c/Users/${USER:-$(id -un)}"
  if [ -d "$WIN_USER_HOME" ]; then
    WIN_MIRROR="$WIN_USER_HOME/.locomo.agent/skills/library/$SKILL_NAME"
    if [ "$DRY_RUN" -eq 1 ]; then
      echo "  [DRY-RUN] Mirror -> $WIN_MIRROR"
    else
      mkdir -p "$WIN_MIRROR"
      cp -a "$SKILL_DEST/." "$WIN_MIRROR/"
      echo "  [MIRROR] Synced Windows Mirror: $WIN_MIRROR"
    fi
  fi
fi

# Auto-ingest modular WikiSkills into local locomo.agent Gateway if running
if [ "$DRY_RUN" -eq 0 ] && command -v curl >/dev/null 2>&1; then
  if curl -sf -m 2 "http://127.0.0.1:8000/health" >/dev/null 2>&1; then
    for mod in "$REPO_DIR"/modules/*; do
      [ -d "$mod" ] || continue
      mname="$(basename "$mod")"
      mkdir -p "$SSOT_HOME/skills/library/$mname"
      cp -a "$mod/." "$SSOT_HOME/skills/library/$mname/"
    done
    echo "[locomo-skill-dev] Triggering WikiSkill ingest on http://127.0.0.1:8000/skills/ingest..."
    curl -sf -m 60 -X POST "http://127.0.0.1:8000/skills/ingest" \
      -H "Content-Type: application/json" \
      -H "X-Agent-Name: locomo-skill-dev-installer" \
      -d '{"library_path":"/root/.locomo.agent/skills/library","force_reindex":false}' || echo "[WARN] Ingest returned non-2xx."
    echo ""
  else
    echo "[locomo-skill-dev] Gateway :8000 offline -> [DRIVERLESS MODE] ready."
  fi
fi

echo "[locomo-skill-dev] Done. Commands: locomo help | locomo docs [topic] | locomo skills [query] | locomo bootcheck"
