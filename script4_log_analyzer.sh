#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author  : Devanshi Sharma | REG NO.:: 24BAI10556
# Course  : Open Source Software | OSS NGMC Capstone
# Purpose : Read a log file line by line, count keyword
#           occurrences, print a summary, and show the last
#           5 matching lines. Retries if file is empty.
# Concepts: while-read loop, if-then, counters, $1 arguments,
#           do-while retry pattern, tail, grep
# Usage   : ./script4_log_analyzer.sh <logfile> [keyword]
#   e.g.  : ./script4_log_analyzer.sh /var/log/syslog error
#           ./script4_log_analyzer.sh /var/log/auth.log failed
# ============================================================

# ── Command-line arguments ──────────────────────────────────
# $1 = first argument (log file path)
# $2 = second argument (keyword); defaults to "error" if not given
LOGFILE="$1"
KEYWORD="${2:-error}"

# ── Validate: ensure a log file path was given ──────────────
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

echo "============================================================"
echo "  Log File Analyzer"
echo "  File   : $LOGFILE"
echo "  Keyword: '$KEYWORD' (case-insensitive)"
echo "============================================================"
echo ""

# ── Do-while style retry if file is empty or missing ────────
# This simulates a do-while: attempt at least once, retry up to MAX_RETRIES
MAX_RETRIES=3
RETRIES=0

# Loop while file does not exist OR is empty (! -s = not has content)
while [ ! -s "$LOGFILE" ] && [ "$RETRIES" -lt "$MAX_RETRIES" ]; do
    RETRIES=$((RETRIES + 1))  # Increment counter

    if [ ! -f "$LOGFILE" ]; then
        echo "  Warning: '$LOGFILE' not found. Attempt $RETRIES/$MAX_RETRIES..."
    else
        echo "  Warning: '$LOGFILE' exists but is empty. Attempt $RETRIES/$MAX_RETRIES..."
    fi
    sleep 1  # Wait 1 second before retrying
done

# ── Final check after retries ───────────────────────────────
if [ ! -f "$LOGFILE" ]; then
    echo "  Error: File '$LOGFILE' not found after $MAX_RETRIES attempts."
    echo "  Common log files to try:"
    echo "    /var/log/syslog       (Debian/Ubuntu)"
    echo "    /var/log/messages     (Fedora/RHEL)"
    echo "    /var/log/auth.log     (Authentication events)"
    echo "    /var/log/kern.log     (Kernel events)"
    exit 1
fi

# ── Count keyword occurrences using while-read loop ─────────
# IFS= prevents stripping of leading/trailing whitespace
# -r prevents backslash interpretation
COUNT=0          # Match counter
LINE_NUMBER=0    # Total line counter

while IFS= read -r LINE; do
    LINE_NUMBER=$((LINE_NUMBER + 1))  # Count every line

    # grep -iq: -i = case-insensitive, -q = quiet (no output, just exit code)
    # echo "$LINE" pipes the current line into grep
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))  # Increment match counter
    fi
done < "$LOGFILE"   # Redirect file into the while loop as stdin

# ── Calculate match percentage ───────────────────────────────
if [ "$LINE_NUMBER" -gt 0 ]; then
    # Bash only does integer arithmetic; multiply by 100 before dividing
    PERCENT=$(( (COUNT * 100) / LINE_NUMBER ))
else
    PERCENT=0
fi

# ── Summary output ───────────────────────────────────────────
echo "  ANALYSIS RESULTS"
echo "  ----------------------------------------------------"
echo "  Total lines in file : $LINE_NUMBER"
echo "  Lines matching '$KEYWORD': $COUNT  ($PERCENT% of file)"
echo ""

# ── Print last 5 matching lines ─────────────────────────────
# grep finds all matches; tail -5 takes the last five; the inner
# while-read loop prints each one with a prefix for readability
if [ "$COUNT" -gt 0 ]; then
    echo "  Last 5 matching lines:"
    echo "  ----------------------------------------------------"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH; do
        echo "  >> $MATCH"
    done
else
    echo "  No lines matched keyword '$KEYWORD' in $LOGFILE."
fi

echo ""
echo "============================================================"
echo "  Analysis complete."
echo "============================================================"
