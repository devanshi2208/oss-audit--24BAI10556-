#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author  : Devanshi Sharma | Reg no.: 24BAI10556
# Course  : Open Source Software | OSS NGMC Capstone
# Purpose : Loop through important system directories and
#           report their size, permissions, and ownership.
#           Also checks Python-specific directories.
# Concepts: for loop, arrays, du, ls -ld, awk, cut, if-d test
# ============================================================

echo "============================================================"
echo "  Disk and Permission Auditor"
echo "  System: $(hostname) | User: $(whoami) | $(date '+%d %b %Y')"
echo "============================================================"

# ── Part 1: Standard System Directories ─────────────────────
# Arrays in bash: declare with parentheses, access with ${ARRAY[@]}
SYSTEM_DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib" "/opt")

echo ""
echo "  SYSTEM DIRECTORY AUDIT"
echo "  ----------------------------------------------------"
# Printf with a format string gives us aligned columns
printf "  %-20s %-8s %-12s %-10s %-10s\n" "Directory" "Size" "Permissions" "Owner" "Group"
echo "  ----------------------------------------------------"

# ── For loop over the array ─────────────────────────────────
for DIR in "${SYSTEM_DIRS[@]}"; do
    # -d tests if path is a directory
    if [ -d "$DIR" ]; then
        # ls -ld shows the directory itself (not its contents)
        # awk extracts specific fields: $1=perms, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')

        # du -sh gives human-readable size; cut -f1 takes the size column
        # 2>/dev/null suppresses "Permission denied" errors from subdirs
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        printf "  %-20s %-8s %-12s %-10s %-10s\n" "$DIR" "$SIZE" "$PERMS" "$OWNER" "$GROUP"
    else
        # Directory does not exist on this system
        printf "  %-20s %-8s\n" "$DIR" "[NOT FOUND]"
    fi
done

# ── Part 2: Python-Specific Directory Check ─────────────────
echo ""
echo "  ----------------------------------------------------"
echo "  PYTHON DIRECTORY AUDIT"
echo "  ----------------------------------------------------"

# Directories where Python libraries and configs live
PYTHON_DIRS=(
    "/usr/lib/python3"
    "/usr/local/lib"
    "$HOME/.local/lib"
    "/usr/share/python3"
)

FOUND_ANY=false

for PY_BASE in "${PYTHON_DIRS[@]}"; do
    # Use glob to find versioned python directories (e.g. python3.11)
    # The nullglob option prevents errors when no matches exist
    shopt -s nullglob
    for FOUND in "${PY_BASE}"* "${PY_BASE}/python"*; do
        if [ -d "$FOUND" ]; then
            FOUND_ANY=true
            PERMS=$(ls -ld "$FOUND" | awk '{print $1}')
            OWNER=$(ls -ld "$FOUND" | awk '{print $3}')
            GROUP=$(ls -ld "$FOUND" | awk '{print $4}')
            SIZE=$(du -sh "$FOUND" 2>/dev/null | cut -f1)

            echo "  Directory  : $FOUND"
            echo "  Size       : ${SIZE:-unknown}"
            echo "  Permissions: $PERMS"
            echo "  Owner/Group: $OWNER / $GROUP"
            echo "  ----------------------------------------------------"
        fi
    done
    shopt -u nullglob
done

# If no Python directories were found, say so
if [ "$FOUND_ANY" = false ]; then
    echo "  No Python library directories found on this system."
    echo "  Install Python: sudo apt install python3"
fi

# ── Part 3: Python Binary Info ───────────────────────────────
echo ""
echo "  PYTHON BINARY LOCATION"
echo "  ----------------------------------------------------"

# which locates a binary on PATH; check exit code with if
if which python3 &>/dev/null; then
    PYTHON_BIN=$(which python3)
    echo "  Binary path: $PYTHON_BIN"
    # ls -la shows detailed info including symlink targets
    ls -la "$PYTHON_BIN"
    echo ""
    echo "  Version: $(python3 --version 2>&1)"
else
    echo "  python3 not found on PATH."
fi

echo ""
echo "============================================================"
echo "  Audit complete."
echo "============================================================"
