#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author : Rahul Malik
# Reg No : 24BAI10816
# Course : Open Source Software | NGMC
# Purpose: Loops through important system directories and
#          reports permissions, owner, group, and disk usage.
#          Also checks Python-specific installation paths.
# ============================================================

# --- Array of standard system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "========================================================"
echo "           DISK AND PERMISSION AUDITOR"
echo "  Author: Rahul Malik | Reg: 24BAI10816"
echo "========================================================"
echo ""
echo "---- System Directory Audit ----"
echo ""

# --- for loop: iterate over each directory in the array ---
for DIR in "${DIRS[@]}"; do
    # Check if the directory exists using the -d test flag
    if [ -d "$DIR" ]; then
        # ls -ld: list the directory itself (not its contents), long format
        # awk '{print $1}' extracts the permission string (e.g., drwxr-xr-x)
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        # awk '{print $3}' and '{print $4}' extract owner and group
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        # du -sh: disk usage, human-readable summary
        # 2>/dev/null: suppress permission-denied errors in restricted dirs
        # cut -f1: take only the size field (before the tab)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "  Directory : $DIR"
        echo "  Perms     : $PERMS"
        echo "  Owner     : $OWNER | Group: $GROUP"
        echo "  Size      : ${SIZE:-N/A}"
        echo "  ------"
    else
        # Directory does not exist on this system
        echo "  $DIR : does not exist on this system"
        echo "  ------"
    fi
done

echo ""
echo "---- Python Installation Path Audit ----"
echo ""

# --- Python-specific paths to check ---
# Using wildcard expansion to find versioned python3.x directories
PYTHON_PATHS=("/usr/bin/python3" "/usr/lib/python3" "/usr/local/lib" "/usr/local/bin/python3")

for PPATH in "${PYTHON_PATHS[@]}"; do
    # -e tests for existence of either file or directory
    if [ -e "$PPATH" ]; then
        # Extract permissions, owner, group in one awk call
        PINFO=$(ls -ld "$PPATH" | awk '{print "Perms: " $1 " | Owner: " $3 " | Group: " $4}')
        echo "  Path      : $PPATH"
        echo "  Info      : $PINFO"
    else
        echo "  Path      : $PPATH => NOT FOUND"
    fi
    echo "  ------"
done

# --- Check Python site-packages if python3 is available ---
if command -v python3 &>/dev/null; then
    # Use python3 itself to report its site-packages directory
    SITE_PKG=$(python3 -c "import site; print(site.getsitepackages()[0])" 2>/dev/null)
    if [ -n "$SITE_PKG" ] && [ -d "$SITE_PKG" ]; then
        PKG_COUNT=$(ls "$SITE_PKG" 2>/dev/null | wc -l)
        echo "  site-packages : $SITE_PKG"
        echo "  Packages      : $PKG_COUNT items installed"
        echo "  ------"
    fi
fi

echo ""
echo "========================================================"
echo "  Audit complete."
echo "========================================================"
