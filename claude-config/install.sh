#!/bin/sh
# Installs the Claude quality-standards files into the user-level
# Claude directory (~/.claude) and appends the Reasoning Standards
# section to each existing wcwr agent file.
#
# POSIX sh equivalent of install.ps1. Safe to run repeatedly: existing
# files are backed up before being replaced, and agent sections are
# only appended once.

set -eu

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${HOME}/.claude"
STAMP="$(date +%Y%m%d-%H%M%S)"

echo "Installing Claude quality standards from $SRC to $DEST"

mkdir -p "$DEST/skills" "$DEST/agents"

# 1. Master CLAUDE.md (back up any existing one first)
if [ -f "$DEST/CLAUDE.md" ]; then
    cp "$DEST/CLAUDE.md" "$DEST/CLAUDE.md.$STAMP.bak"
    echo "  Backed up existing CLAUDE.md to CLAUDE.md.$STAMP.bak"
fi
cp "$SRC/CLAUDE.md" "$DEST/CLAUDE.md"
echo "  Installed CLAUDE.md"

# 2. Skill files
for f in "$SRC"/skills/*.md; do
    name="$(basename "$f")"
    if [ -f "$DEST/skills/$name" ]; then
        cp "$DEST/skills/$name" "$DEST/skills/$name.$STAMP.bak"
    fi
    cp "$f" "$DEST/skills/$name"
    echo "  Installed skills/$name"
done

# 3. Append Reasoning Standards to each existing agent file, once
for f in "$SRC"/agents/*.reasoning-standards.md; do
    agent_name="$(basename "$f" .reasoning-standards.md).md"
    agent_path="$DEST/agents/$agent_name"

    if [ ! -f "$agent_path" ]; then
        echo "  WARNING: agent file not found, skipped: agents/$agent_name (create the agent first, then rerun this script)" >&2
        continue
    fi

    if grep -q '## Reasoning Standards' "$agent_path"; then
        echo "  agents/$agent_name already has a Reasoning Standards section, skipped"
        continue
    fi

    cp "$agent_path" "$agent_path.$STAMP.bak"
    # Strip the leading HTML paste-instruction comment, then append
    {
        printf '\n'
        awk 'BEGIN { skipping = 0; started = 0 }
             !started && /^[[:space:]]*<!--/ { skipping = 1; started = 1 }
             skipping { if (/-->/) { skipping = 0; blank = 1 }; next }
             blank && /^[[:space:]]*$/ { next }
             { blank = 0; started = 1; print }' "$f"
    } >> "$agent_path"
    echo "  Appended Reasoning Standards to agents/$agent_name"
done

echo ""
echo "Done. New Claude sessions will pick these up automatically."
