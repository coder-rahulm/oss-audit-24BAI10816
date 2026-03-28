#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author : Rahul Malik
# Reg No : 24BAI10816
# Course : Open Source Software | NGMC
# Purpose: Checks if key FOSS packages are installed, prints
#          version/license info, and states a philosophy note
#          about each using a case statement.
# ============================================================

# --- Array of packages to inspect ---
PACKAGES=("python3" "git" "vim" "curl" "gcc")

echo "========================================================"
echo "             FOSS PACKAGE INSPECTOR"
echo "  Author: Rahul Malik | Reg: 24BAI10816"
echo "========================================================"

# --- Loop through each package in the array ---
for PACKAGE in "${PACKAGES[@]}"; do
    echo ""
    echo ">> Package: $PACKAGE"
    echo "   ----------------------------------------"

    # --- if-then-else: detect which package manager is available ---
    if command -v dpkg &>/dev/null; then
        # Debian/Ubuntu: use dpkg -l to check installation
        if dpkg -l "$PACKAGE" &>/dev/null 2>&1; then
            echo "   Status  : INSTALLED"
            # grep "^ii" matches installed packages; awk extracts the version field
            dpkg -l "$PACKAGE" 2>/dev/null | grep "^ii" | awk '{print "   Version : " $3}'
        else
            echo "   Status  : NOT INSTALLED"
        fi
    elif command -v rpm &>/dev/null; then
        # Red Hat/Fedora: use rpm -q to check installation
        if rpm -q "$PACKAGE" &>/dev/null; then
            echo "   Status  : INSTALLED"
            # rpm -qi gives detailed info; grep extracts Version and License lines
            rpm -qi "$PACKAGE" | grep -E "^Version|^License" | awk '{print "   " $0}'
        else
            echo "   Status  : NOT INSTALLED"
        fi
    else
        # Fallback: use 'which' to detect if the binary is on PATH
        if which "$PACKAGE" &>/dev/null; then
            echo "   Status  : FOUND in PATH (package manager unavailable)"
        else
            echo "   Status  : NOT FOUND"
        fi
    fi

    # --- case statement: print an open-source philosophy note per package ---
    case $PACKAGE in
        python3)
            echo "   License : PSF License v2 (permissive, free as in freedom)"
            echo "   Note    : Python — the language the world chose for AI, science, and the web"
            ;;
        git)
            echo "   License : GPL v2"
            echo "   Note    : Git — Linus Torvalds built it when proprietary tools let him down"
            ;;
        vim)
            echo "   License : Charityware (GPL-compatible)"
            echo "   Note    : Vim — 30+ years old and still the editor of Unix craftspeople"
            ;;
        curl)
            echo "   License : MIT/curl license"
            echo "   Note    : curl — silently powering billions of API calls every single day"
            ;;
        gcc)
            echo "   License : GPL v3 with GCC Runtime Library Exception"
            echo "   Note    : GCC — the compiler that compiles itself; freedom at the hardware level"
            ;;
        *)
            echo "   Note    : An open-source tool quietly shaping the world"
            ;;
    esac
    echo "   ----------------------------------------"
done

echo ""
echo "========================================================"
echo "  Inspection complete."
echo "========================================================"
