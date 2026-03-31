#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author : Shrey Dave (24BSA10099)
# Purpose: Interactively create a personal open-source
#          manifesto and save it to a text file
# ============================================================

echo "╔══════════════════════════════════════════════════════╗"
echo "║     OPEN SOURCE MANIFESTO — Shrey Dave              ║"
echo "╠══════════════════════════════════════════════════════╣"
echo "║  Let's craft your open-source philosophy!           ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

# --- Gather responses ---
read -p "🔧 Your favourite open-source tool : " TOOL
read -p "🌍 What does freedom mean to you   : " FREEDOM
read -p "🚀 What will you build & share     : " BUILD
read -p "💡 Why does open source matter      : " WHY

DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)
OUTPUT="manifesto_${AUTHOR}.txt"

# --- Generate manifesto ---
cat > "$OUTPUT" <<EOF
═══════════════════════════════════════════════════
        MY OPEN SOURCE MANIFESTO
        By: Shrey Dave (24BSA10099)
        Date: $DATE
═══════════════════════════════════════════════════

On $DATE, I affirm that open source is about $FREEDOM.

Tools like $TOOL demonstrate the incredible power of
community-driven collaboration and shared knowledge.

I commit to building $BUILD and sharing it freely
with the world, because $WHY.

Open source is not just code — it is a philosophy
of transparency, cooperation, and collective growth.

═══════════════════════════════════════════════════
    "The best way to predict the future is to
     build it — together, in the open."
═══════════════════════════════════════════════════
EOF

echo ""
echo "[✔] Manifesto saved to: $OUTPUT"
echo ""
echo "--- Your Manifesto ---"
cat "$OUTPUT"
