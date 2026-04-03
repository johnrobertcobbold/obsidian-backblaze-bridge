#!/bin/bash
# Install the Obsidian-to-Backblaze mirror service

# 1. Make the sync script executable
chmod +x /Users/johnrobertcobbold/Documents/tech/obsidian-backblaze-bridge/sync.sh

# 2. Copy the plist to the system folder
cp /Users/johnrobertcobbold/Documents/tech/obsidian-backblaze-bridge/local.obsidian.mirror.plist ~/Library/LaunchAgents/

# 3. Load it
launchctl unload ~/Library/LaunchAgents/local.obsidian.mirror.plist 2>/dev/null
launchctl load ~/Library/LaunchAgents/local.obsidian.mirror.plist

echo "✅ Mirror active. Changes in iCloud will sync to ~/obsidian every 5 seconds."