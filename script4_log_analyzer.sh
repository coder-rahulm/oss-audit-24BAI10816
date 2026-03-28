#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author : Rahul Malik
# Reg No : 24BAI10816
# Course : Open Source Software | NGMC
# Purpose: Reads a log file line by line, counts occurrences
#          of a keyword, and prints the last 5 matching lines.
# Usage  : ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# $1 is the first command-line argument: the log file path
LOGFILE=$1
# $2 is the optional second argument: keyword to search for
# ${2:-"error"} means: use $2 if set, otherwise default to "error"
KEYWORD=${2:-"error"}

# --- Counter variable initialised to zero ---
COUNT=0

echo "========================================================"
echo "              LOG FILE ANALYZER"
echo "  Author: Rahul Malik | Reg: 24BAI10816"
echo "========================================================"

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Check that the file actually exists (-f = regular file) ---
if [ ! -f "$LOGFILE" ]; then
    echo "  Error: File '$LOGFILE' not found."
    echo "  Try: /var/log/syslog, /var/log/auth.log, or /var/log/messages"
    exit 1
fi

# --- Handle empty file with a helpful retry message ---
# -s tests if file exists and has size greater than zero
if [ ! -s "$LOGFILE" ]; then
    echo "  Warning: '$LOGFILE' is empty."
    echo "  Retry with a non-empty log file."
    exit 0
fi

echo ""
echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo "  ----------------------------------------"

# --- while read loop: process file one line at a time ---
# IFS= prevents word splitting; -r prevents backslash interpretation
while IFS= read -r LINE; do
    # if-then: check if the current line contains the keyword
    # grep -iq: case-insensitive (-i), quiet (-q, no output, just exit code)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        # Arithmetic: increment counter using $(( ))
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"   # Redirect the file into the while loop's stdin

echo ""
echo "  Result   : '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# --- Print the last 5 matching lines ---
# grep -i: case-insensitive match across entire file
# tail -5: show only the last 5 results
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -n "$MATCHES" ]; then
    echo "  Last 5 matching lines:"
    echo "  ----------------------------------------"
    # Print each of the last 5 matches with a leading indent
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  > $MATCH_LINE"
    done
else
    echo "  No matching lines found for '$KEYWORD'."
fi

echo ""
echo "========================================================"
echo "  Analysis complete."
echo "========================================================"
