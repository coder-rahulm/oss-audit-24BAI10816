#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author : Rahul Malik
# Reg No : 24BAI10816
# Course : Open Source Software | NGMC
# Purpose: Interactively asks the user three questions and
#          generates a personalised open-source philosophy
#          statement, saved to a .txt file.
# ============================================================

# --- Alias concept demonstrated (works in interactive shells) ---
# alias manifesto='cat manifesto_$(whoami).txt'
# Run 'source script5_manifesto_generator.sh' in interactive mode to use alias.

echo "========================================================"
echo "       OPEN SOURCE MANIFESTO GENERATOR"
echo "  Author: Rahul Malik | Reg: 24BAI10816"
echo "========================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open-source philosophy statement."
echo ""

# --- read: get interactive user input ---
# -p flag displays a prompt before waiting for input
read -p "  1. Name one open-source tool you use every day: " TOOL
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""
echo "  Generating your manifesto..."
echo ""

# --- Capture current date for the manifesto header ---
DATE=$(date '+%d %B %Y')

# --- String concatenation: build output filename using $(whoami) ---
OUTPUT="manifesto_$(whoami).txt"

# --- Write manifesto to file using a heredoc (cat > file << EOF) ---
# Heredoc allows multi-line strings with variable expansion inside
# All variables ($TOOL, $FREEDOM, $BUILD, $DATE) are expanded here
cat > "$OUTPUT" << EOF
========================================================
           OPEN SOURCE MANIFESTO
   Name   : $(whoami)
   Date   : $DATE
   Course : Open Source Software | VIT Bhopal
========================================================

I am a student of technology in an age built on shared foundations.

Every day I rely on $TOOL — a tool I did not build alone,
a tool shaped by thousands of contributors across the world
who believed that knowledge belongs to everyone,
not just those who can afford to license it.

To me, freedom means $FREEDOM.
In the context of software, that means the freedom to read
the code that runs my world, to change it when it fails me,
and to share those changes so that someone I will never meet
can benefit from my work — just as I have benefited from theirs.

I commit to building $BUILD and sharing it freely.
Not because I am legally required to, but because I understand
that every tool I was handed was itself given freely by someone
who made the same choice before me.
The chain of generosity does not end with me.

Open source is not merely a licensing model.
It is a statement about how human knowledge should move:
openly, quickly, and across every border.

History has proven that the sum of shared knowledge
grows faster than the sum of hoarded knowledge.
I choose to be on the right side of that equation.

========================================================
  "Software is like sex: it's better when it's free."
  — Linus Torvalds
========================================================
EOF

# --- Confirm file was created and display it ---
if [ -f "$OUTPUT" ]; then
    echo "  Manifesto saved to: $OUTPUT"
    echo ""
    echo "========================================================"
    # cat: display the contents of the generated file
    cat "$OUTPUT"
    echo "========================================================"
else
    echo "  Error: Could not write manifesto to file."
    exit 1
fi
