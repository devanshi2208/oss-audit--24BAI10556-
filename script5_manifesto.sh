#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author  : Devanshi Sharma | REG No: 24BAI10556
# Course  : Open Source Software | OSS NGMC Capstone
# Purpose : Interactively ask the user three questions and
#           generate a personalised open-source philosophy
#           statement, saving it to a .txt file.
# Concepts: read (user input), string concatenation, file
#           output with > and >>, date command, aliases
#           (demonstrated via comment)
# ============================================================

# ── Alias concept (demonstrated via comment) ─────────────────
# In a real shell session you could alias this script for convenience:
#   alias manifesto='bash ~/script5_manifesto.sh'
# This is itself an open-source value: make tools easy to share
# and reuse. An alias is a short name for a longer command.
# List your aliases with: alias
# Remove one with: unalias manifesto

echo "============================================================"
echo "  Open Source Manifesto Generator"
echo "  Answer three questions to compose your personal"
echo "  open-source philosophy statement."
echo "============================================================"
echo ""

# ── Interactive input using 'read' ───────────────────────────
# -p flag displays a prompt without a newline before reading input
# The variable name after 'read' stores what the user types

read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""

read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""

read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# ── Metadata ─────────────────────────────────────────────────
# date with format string creates a human-readable date stamp
DATE=$(date '+%d %B %Y')

# whoami gets the current username for personalising the file name
AUTHOR=$(whoami)

# String concatenation to build the output filename
# $(whoami) replaces spaces safely by using the username
OUTPUT="manifesto_${AUTHOR}.txt"

echo "  Generating your manifesto..."
echo ""

# ── Write file header using > (overwrite) ────────────────────
# > creates the file if it doesn't exist, or OVERWRITES if it does
echo "============================================" > "$OUTPUT"
echo "   MY OPEN SOURCE MANIFESTO"               >> "$OUTPUT"
echo "   Author : $AUTHOR"                        >> "$OUTPUT"
echo "   Date   : $DATE"                          >> "$OUTPUT"
echo "============================================" >> "$OUTPUT"
echo ""                                            >> "$OUTPUT"

# ── Build manifesto paragraph via string concatenation ───────
# += appends to an existing string variable
MANIFESTO="Every day, I rely on $TOOL — "
MANIFESTO+="a tool I did not pay for, built by people I have never met, "
MANIFESTO+="who chose to share their work with the world freely. "
MANIFESTO+="To me, freedom means $FREEDOM: "
MANIFESTO+="not merely the absence of restriction, "
MANIFESTO+="but the active presence of possibility — "
MANIFESTO+="the right to look inside something, understand it, change it, "
MANIFESTO+="and pass it on. "
MANIFESTO+="Open source embodies that. "
MANIFESTO+="It is a belief that knowledge compounds when it is shared, "
MANIFESTO+="that every tool built on the work of others carries "
MANIFESTO+="a responsibility to give something back. "
MANIFESTO+="One day, I will build $BUILD — "
MANIFESTO+="and when I do, I will share it openly, "
MANIFESTO+="because that is how the next person gets to stand on my shoulders."

# ── Write manifesto to file using >> (append) ────────────────
# >> APPENDS to an existing file without overwriting
echo "$MANIFESTO" >> "$OUTPUT"
echo ""           >> "$OUTPUT"

# ── Write signature ──────────────────────────────────────────
echo "— $AUTHOR, $DATE"                           >> "$OUTPUT"
echo ""                                            >> "$OUTPUT"
echo "============================================" >> "$OUTPUT"

# ── Display result to terminal ───────────────────────────────
echo "  ============================================================"
echo "  Manifesto saved to: $OUTPUT"
echo "  ============================================================"
echo ""
# cat reads and prints the file contents
cat "$OUTPUT"
echo ""
echo "============================================================"
echo "  Share it freely. That is the whole point."
echo "============================================================"
