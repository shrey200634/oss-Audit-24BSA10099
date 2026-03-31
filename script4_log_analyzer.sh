#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author : Shrey Dave (24BSA10099)
# Purpose: Parse a log file, count keyword occurrences, and
#          display the last matching entries with context
# ============================================================

LOGFILE=$1
KEYWORD=${2:-"error"}

echo "╔══════════════════════════════════════════════════════╗"
echo "║          LOG ANALYZER — Shrey Dave                  ║"
echo "╠══════════════════════════════════════════════════════╣"
echo "║  Reg. No: 24BSA10099                                ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

# --- Validate input ---
if [ -z "$LOGFILE" ]; then
    echo "[✘] Usage: $0 <logfile> [keyword]"
    echo "    Example: $0 /var/log/syslog error"
    exit 1
fi

if [ ! -f "$LOGFILE" ]; then
    echo "[✘] File not found: $LOGFILE"
    exit 1
fi

# --- File info ---
FILE_SIZE=$(du -h "$LOGFILE" 2>/dev/null | cut -f1)
TOTAL_LINES=$(wc -l < "$LOGFILE")
echo "File     : $LOGFILE"
echo "Size     : $FILE_SIZE"
echo "Lines    : $TOTAL_LINES"
echo "Keyword  : '$KEYWORD'"
echo ""

# --- Count keyword occurrences ---
COUNT=0
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "=== Results ==="
echo "Keyword '$KEYWORD' found $COUNT time(s) in the log."
echo ""

# --- Show last 5 matches ---
if [ "$COUNT" -gt 0 ]; then
    echo "--- Last 5 Matches ---"
    grep -in "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH; do
        echo "  $MATCH"
    done
else
    echo "[i] No matches found for '$KEYWORD'."
fi
echo ""
echo "--- Analysis Complete ---"
