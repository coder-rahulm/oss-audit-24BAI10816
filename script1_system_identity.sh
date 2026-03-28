#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author : Rahul Malik
# Reg No : 24BAI10816
# Course : Open Source Software | NGMC
# Purpose: Displays a structured system identity banner
#          showing OS info, user, uptime, and license details.
# ============================================================

# --- Student and project variables ---
STUDENT_NAME="Rahul Malik"
ROLL_NO="24BAI10816"
SOFTWARE_CHOICE="Python (PSF License)"

# --- Command substitution: capture live system information ---
# /etc/os-release holds distro metadata; we extract PRETTY_NAME
DISTRO=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
# uname -r returns the running kernel version string
KERNEL=$(uname -r)
# whoami returns the currently logged-in username
USER_NAME=$(whoami)
# $HOME is a shell environment variable for the user's home directory
HOME_DIR=$HOME
# uptime -p gives human-readable uptime like "up 2 hours, 34 minutes"
UPTIME=$(uptime -p)
# date with a format string produces a readable timestamp
CURRENT_DATE=$(date '+%A, %d %B %Y %H:%M:%S')
# Python version via command substitution (stderr redirected to stdout)
PYTHON_VER=$(python3 --version 2>&1)

# --- License message based on the OS ---
OS_LICENSE="GNU GPL v2 (Linux Kernel) — Freedom to use, study, modify, redistribute"

# --- Display formatted banner ---
echo "========================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "========================================================"
echo "  Student     : $STUDENT_NAME"
echo "  Reg No      : $ROLL_NO"
echo "  Software    : $SOFTWARE_CHOICE"
echo "--------------------------------------------------------"
echo "  Distribution: $DISTRO"
echo "  Kernel Ver  : $KERNEL"
echo "  Logged User : $USER_NAME"
echo "  Home Dir    : $HOME_DIR"
echo "  System Up   : $UPTIME"
echo "  Date & Time : $CURRENT_DATE"
echo "--------------------------------------------------------"
echo "  OS License  : $OS_LICENSE"
echo "  Python Ver  : $PYTHON_VER"
echo "========================================================"
echo "  'Open source: the foundation everything else runs on'"
echo "========================================================"
