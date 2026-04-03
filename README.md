# Obsidian-Backblaze Bridge 🌉

A robust macOS background service that mirrors an **iCloud-based Obsidian Vault** to a local directory (~/obsidian). 

### The Problem
Backblaze cannot consistently backup files stored in iCloud because they are often "ghosted" (offloaded to the cloud) or locked by macOS metadata. 

### The Solution
This bridge uses a modern version of rsync to create a physical, "de-ghosted" copy of your vault every time a file changes. This ensures Backblaze always has a local file to grab, even if the iCloud original is currently syncing.

---

## 🛠 Prerequisites

1. **Modern Rsync**: The default macOS rsync (v2.6.9) is too old for iCloud metadata and Emojis.
   `brew install rsync`
   
2. **Full Disk Access**: 
   Add /opt/homebrew/bin/rsync and /bin/bash to **System Settings > Privacy & Security > Full Disk Access**.

3. **iCloud Settings**: For best results, disable **"Optimize Mac Storage"** in your iCloud Drive settings to ensure notes stay "hydrated" on your SSD.

---

## 🏗 Project Structure

* **sync.sh**: The engine. Uses rsync v3+ with UTF-8 support and a 10-second timeout to handle "ghosted" iCloud files without hanging.
* **local.obsidian.mirror.plist**: The brain. A macOS LaunchAgent that watches your iCloud folder and triggers the sync 5 seconds after any change.

---

## 🚀 Installation & Setup

1. **Deploy the Script**:
   Ensure sync.sh is executable:
   `chmod +x ~/Documents/tech/obsidian-backblaze-bridge/sync.sh`

2. **Register the Service**:
   Link the .plist to your user agents:
   `cp local.obsidian.mirror.plist ~/Library/LaunchAgents/`
   `launchctl load ~/Library/LaunchAgents/local.obsidian.mirror.plist`

---

## 🔍 Monitoring & Verification

### Status Check
To see if the service is active (Look for a 0 or a PID in the first column):
`launchctl list | grep obsidian.mirror`

### Log Review
* **Success Log**: tail -f /tmp/obsidian_mirror.log
* **Error Log**: tail -f /tmp/obsidian_mirror.err

### Real-Time Verification
To see the 5 most recently synced files across your entire backup vault:
`find ~/obsidian/johnrobertcobbold/ -type f -not -path '*/.*' -exec ls -lt {} + | head -n 5`

---

## ⚠️ Known Limitations
If rsync reports a STREAM (96) error, the file is currently "in the cloud" and not on your disk. The script will automatically skip these files and try again on the next change. To force a fix, right-click the file/folder in Finder and select "Download Now".