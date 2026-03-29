#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author  : Devanshi Sharma | Reg. no. : 24BAI10556
# Course  : Open Source Software | OSS NGMC Capstone
# Purpose : Display a formatted system info screen showing
#           kernel, user, uptime, date, and OS license info.
# Concepts: Variables, command substitution $(), echo formatting
# ============================================================

# ── Variables ───────────────────────────────────────────────
STUDENT_NAME="Devanshi Sharma"        
Reg_no="24BAI10556"
SOFTWARE_CHOICE="Python"          

# ── Gather system info via command substitution $() ─────────
# uname -r returns the running kernel version
KERNEL=$(uname -r)

# Read the PRETTY_NAME field from os-release for distribution name
DISTRO=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')

# whoami returns the name of the currently logged-in user
USER_NAME=$(whoami)

# $HOME is a built-in shell variable pointing to the home directory
HOME_DIR=$HOME

# uptime -p gives a human-readable uptime (e.g., "up 2 hours, 34 minutes")
UPTIME=$(uptime -p)

# date with a custom format string for readable output
CURRENT_DATE=$(date '+%A, %d %B %Y  %H:%M:%S')

# Hostname of the machine
HOSTNAME=$(hostname)

# ── License message ─────────────────────────────────────────
# Linux kernel is under GPL v2; Python is under PSF License
OS_LICENSE="GPL v2 (Linux Kernel)"
PYTHON_LICENSE="PSF License v2 (Python)"

# ── Display formatted output ─────────────────────────────────
echo "============================================================"
echo "       Open Source Audit — System Identity Report"
echo "============================================================"
echo "  Student      : $STUDENT_NAME ($Reg_no)"
echo "  Software     : $SOFTWARE_CHOICE"
echo "============================================================"
echo ""
echo "  Hostname     : $HOSTNAME"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  User         : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date/Time    : $CURRENT_DATE"
echo ""
echo "  OS License   : $OS_LICENSE"
echo "  Lang License : $PYTHON_LICENSE"
echo ""
echo "============================================================"
echo "  This system runs entirely on Free and Open Source Software."
echo "  Freedom to USE  | STUDY  | MODIFY  | SHARE"
echo "============================================================"
