#!/bin/bash
# ============================================================
# Script 2: Package Inspector
# Author : Shrey Dave (24BSA10099)
# Purpose: Check if the chosen OSS package is installed and
#          display detailed information about it
# ============================================================

PACKAGE="git"

echo "╔══════════════════════════════════════════════════════╗"
echo "║          PACKAGE INSPECTOR — Shrey Dave             ║"
echo "╠══════════════════════════════════════════════════════╣"
echo "║  Inspecting package: $PACKAGE"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

# --- Check installation ---
if dpkg -l 2>/dev/null | grep -qw "$PACKAGE"; then
    echo "[✔] '$PACKAGE' is INSTALLED."
    echo ""
    echo "--- Package Details ---"
    dpkg -s "$PACKAGE" 2>/dev/null | grep -E "^(Package|Version|Status|Maintainer|Description):"
    echo ""
elif command -v "$PACKAGE" &>/dev/null; then
    echo "[✔] '$PACKAGE' is available (not via dpkg)."
    echo "    Location: $(which $PACKAGE)"
else
    echo "[✘] '$PACKAGE' is NOT installed."
    echo "    Install it with: sudo apt install $PACKAGE"
fi

# --- Show version ---
if command -v "$PACKAGE" &>/dev/null; then
    echo "--- Version ---"
    $PACKAGE --version 2>/dev/null
    echo ""
fi

# --- Software context ---
echo "--- About the Software ---"
case $PACKAGE in
    git)
        echo "  Git is a distributed version control system created by"
        echo "  Linus Torvalds in 2005. It tracks changes in source code"
        echo "  and enables non-linear, collaborative development."
        echo "  License: GNU GPL v2"
        ;;
    apache2)
        echo "  Apache HTTP Server — the backbone of the open web."
        ;;
    mysql)
        echo "  MySQL — the world's most popular open-source database."
        ;;
    firefox)
        echo "  Firefox — a privacy-focused open-source web browser."
        ;;
    *)
        echo "  No additional context available for '$PACKAGE'."
        ;;
esac
