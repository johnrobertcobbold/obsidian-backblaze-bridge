#!/bin/bash
# Mirror script optimized for iCloud "Ghost" files

export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

RSYNC_BIN="/opt/homebrew/bin/rsync"
SOURCE="/Users/johnrobertcobbold/Library/Mobile Documents/iCloud~md~obsidian/Documents/johnrobertcobbold/"
DEST="/Users/johnrobertcobbold/obsidian/johnrobertcobbold/"

# Ensure destination exists
/bin/mkdir -p "$DEST"

# --ignore-errors: Continues deleting/syncing even if some files are unreadable
# --partial: Keeps what it CAN download
# --timeout=10: Prevents the script from hanging on a "stuck" iCloud file
$RSYNC_BIN -av8 --inplace --partial --delete \
--ignore-errors --timeout=10 \
--exclude ".DS_Store" \
"$SOURCE" "$DEST" || true