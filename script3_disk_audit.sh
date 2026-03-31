#!/bin/bash
# ============================================================
# Script 3: Disk & Directory Audit
# Author : Shrey Dave (24BSA10099)
# Purpose: Audit key system directories for size, ownership,
#          and permissions; check Git config presence
# ============================================================

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "╔══════════════════════════════════════════════════════╗"
echo "║         DISK & DIRECTORY AUDIT — Shrey Dave         ║"
echo "╠══════════════════════════════════════════════════════╣"
echo "║  Reg. No: 24BSA10099                                ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

# --- Overall disk usage ---
echo "=== Overall Disk Usage ==="
df -h / 2>/dev/null | awk 'NR==1 || /\/$/'
echo ""

# --- Directory-level audit ---
echo "=== Directory-Level Audit ==="
printf "%-15s %-15s %-10s %-10s %s\n" "DIRECTORY" "PERMISSIONS" "OWNER" "GROUP" "SIZE"
printf "%-15s %-15s %-10s %-10s %s\n" "---------" "-----------" "-----" "-----" "----"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(stat -c '%A' "$DIR" 2>/dev/null)
        OWNER=$(stat -c '%U' "$DIR" 2>/dev/null)
        GROUP=$(stat -c '%G' "$DIR" 2>/dev/null)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-15s %-15s %-10s %-10s %s\n" "$DIR" "$PERMS" "$OWNER" "$GROUP" "$SIZE"
    else
        printf "%-15s %-15s\n" "$DIR" "[NOT FOUND]"
    fi
done

echo ""

# --- Git configuration check ---
echo "=== Git Configuration Check ==="
if [ -f "$HOME/.gitconfig" ]; then
    echo "[✔] Git global config found at $HOME/.gitconfig"
    echo "--- Contents ---"
    cat "$HOME/.gitconfig"
elif [ -f "$HOME/.config/git/config" ]; then
    echo "[✔] Git config found at $HOME/.config/git/config"
else
    echo "[!] No Git global configuration found."
    echo "    Set it up with:"
    echo "      git config --global user.name \"Shrey Dave\""
    echo "      git config --global user.email \"your.email@example.com\""
fi
