#!/bin/bash
# ============================================================
# Script 1: System Information & Environment Audit
# Author : Shrey Dave (24BSA10099)
# Purpose: Gather and display system-level details for audit
# ============================================================

STUDENT_NAME="Shrey Dave"
REG_NO="24BSA10099"
SOFTWARE_CHOICE="Git"

KERNEL=$(uname -r)
ARCH=$(uname -m)
USER_NAME=$(whoami)
HOSTNAME=$(hostname)
UPTIME=$(uptime -p 2>/dev/null || uptime)
DATE=$(date '+%A, %d %B %Y — %I:%M %p')
DISTRO=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
SHELL_INFO=$SHELL
TOTAL_MEM=$(free -h 2>/dev/null | awk '/Mem:/{print $2}')

echo "╔══════════════════════════════════════════════════════╗"
echo "║       OPEN SOURCE SOFTWARE AUDIT — SYSTEM INFO      ║"
echo "╠══════════════════════════════════════════════════════╣"
echo "║  Student   : $STUDENT_NAME"
echo "║  Reg. No   : $REG_NO"
echo "║  Software  : $SOFTWARE_CHOICE"
echo "╠══════════════════════════════════════════════════════╣"
echo "║  Kernel    : $KERNEL ($ARCH)"
echo "║  Distro    : $DISTRO"
echo "║  Hostname  : $HOSTNAME"
echo "║  User      : $USER_NAME"
echo "║  Shell     : $SHELL_INFO"
echo "║  Memory    : $TOTAL_MEM"
echo "║  Uptime    : $UPTIME"
echo "║  Date      : $DATE"
echo "║  License   : GPL v2 (Git & Linux Kernel)"
echo "╚══════════════════════════════════════════════════════╝"

# Check if Git is installed and show version
if command -v git &>/dev/null; then
    GIT_VER=$(git --version)
    echo ""
    echo "[✔] $GIT_VER is installed on this system."
else
    echo ""
    echo "[✘] Git is NOT installed. Install it with: sudo apt install git"
fi
