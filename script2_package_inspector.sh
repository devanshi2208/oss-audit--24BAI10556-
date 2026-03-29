#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author  : Devanshi Sharma | Reg no. : 24BAI10556
# Course  : Open Source Software | OSS NGMC Capstone
# Purpose : Check if a FOSS package is installed, print its
#           version and license info, and display a philosophy
#           note based on the package name.
# Concepts: if-then-else, case statement, rpm/dpkg, grep, pipe
# Usage   : ./script2_package_inspector.sh [package_name]
#           e.g.: ./script2_package_inspector.sh python3
# ============================================================

# ── Package to inspect (default: python3) ──────────────────
# ${1:-"python3"} means: use $1 if given, otherwise "python3"
PACKAGE=${1:-"python3"}

echo "============================================================"
echo "  FOSS Package Inspector"
echo "  Checking: $PACKAGE"
echo "============================================================"
echo ""

# ── Check if the package binary exists on PATH ──────────────
# 'which' returns exit code 0 if found, non-zero if not found
if which "$PACKAGE" &>/dev/null; then
    # ── Package is installed ────────────────────────────────
    echo "  STATUS  : ✔  $PACKAGE is INSTALLED"
    echo "  Binary  : $(which $PACKAGE)"
    echo ""

    # ── Get version information ─────────────────────────────
    # Try common version flags; redirect stderr to stdout with 2>&1
    VERSION=$("$PACKAGE" --version 2>&1 | head -1)
    echo "  Version : $VERSION"
    echo ""

    # ── Package manager details (APT/dpkg or RPM) ───────────
    # Check for dpkg (Debian/Ubuntu) first
    if command -v dpkg &>/dev/null; then
        echo "  Package Manager: APT / dpkg"
        # dpkg -l lists packages; grep "^ii" filters installed ones
        dpkg -l "$PACKAGE" 2>/dev/null | grep "^ii" | \
            awk '{print "  Installed    : " $2 " (version " $3 ")"}'
        # Show copyright file path for license information
        echo "  License info : /usr/share/doc/$PACKAGE/copyright"

    # Check for rpm (Fedora/RHEL/CentOS)
    elif command -v rpm &>/dev/null; then
        echo "  Package Manager: RPM"
        # rpm -qi gives detailed package info; grep filters specific fields
        rpm -qi "$PACKAGE" 2>/dev/null | grep -E 'Version|License|Summary'
    fi

else
    # ── Package is NOT installed ────────────────────────────
    echo "  STATUS  : ✘  $PACKAGE is NOT installed"
    echo ""
    echo "  Install on Debian/Ubuntu : sudo apt install $PACKAGE"
    echo "  Install on Fedora/RHEL   : sudo dnf install $PACKAGE"
fi

echo ""
echo "------------------------------------------------------------"
echo "  Open Source Philosophy Note:"
echo "------------------------------------------------------------"

# ── Case statement: philosophy note based on package name ───
# Each pattern matches a package name and prints a philosophy quote
case "$PACKAGE" in
    python3|python)
        echo "  Python: 'Readability counts.' — The Zen of Python (PEP 20)"
        echo "  A language built by a community for humans, not just machines."
        echo "  Licensed under the PSF License — free to use, study, and share."
        ;;
    git)
        echo "  Git: Linus Torvalds built this when proprietary version control"
        echo "  (BitKeeper) was revoked from the Linux project. Frustration"
        echo "  became invention. Freedom from vendor lock-in, forever."
        ;;
    httpd|apache2)
        echo "  Apache HTTP Server: Powers roughly 30% of all websites globally."
        echo "  The 'A' in LAMP. Open source infrastructure that built the web."
        ;;
    mysql|mariadb)
        echo "  MySQL/MariaDB: A dual-license story — GPL for open use, commercial"
        echo "  for those who need proprietary embedding. MariaDB forked when"
        echo "  Oracle acquired MySQL — community governance in action."
        ;;
    vlc)
        echo "  VLC: Built by students at École Centrale Paris who needed a tool"
        echo "  that didn't exist. Plays anything. Licensed under LGPL/GPL."
        echo "  Proof that student projects can change the world."
        ;;
    firefox)
        echo "  Firefox: A non-profit fighting for an open web against monopoly."
        echo "  Mozilla exists because the web is too important to be controlled"
        echo "  by a single corporation. Open source as democratic infrastructure."
        ;;
    libreoffice)
        echo "  LibreOffice: Born from a community fork of OpenOffice.org when"
        echo "  Oracle's stewardship was questioned. A lesson in how communities"
        echo "  protect their tools by forking — freedom to do so is essential."
        ;;
    gcc|clang)
        echo "  $PACKAGE: The compiler that compiles the open-source world."
        echo "  Without free compilers, no other free software could be built."
        echo "  The toolchain is the foundation of all foundations."
        ;;
    vim|neovim|nano|emacs)
        echo "  $PACKAGE: The editor you chose to be free. All are open source."
        echo "  The editor wars are a FOSS tradition — because freedom means"
        echo "  choosing your own tools, and keeping them forever."
        ;;
    *)
        # Default case for any unrecognised package
        echo "  $PACKAGE: Every open-source tool carries the story of someone"
        echo "  who solved a real problem and chose to share the solution freely."
        echo "  That choice compounds — it is how the ecosystem was built."
        ;;
esac

echo ""
echo "============================================================"
