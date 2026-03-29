# oss-audit-[24BAI10556]

## The Open Source Audit — Capstone Project
**Course:** Open Source Software | OSS NGMC  
**Student:** Devanshi Sharma | **Reg Number:** 24BAI10556 
**Software Audited:** Python Programming Language (PSF License v2)  

---

## Overview

This repository contains the five shell scripts for the OSS Capstone Project: *The Open Source Audit*. The project conducts a structured audit of **Python** — examining its origin story, license, philosophical foundations, Linux footprint, and ecosystem — alongside five practical shell scripts demonstrating Linux and open-source tooling skills.

The full project report is submitted separately as a PDF on the VITyarthi portal.

---

## Repository Structure

```
oss-audit-24BAI10556/
├── script1_system_identity.sh    # System Identity Report
├── script2_package_inspector.sh  # FOSS Package Inspector
├── script3_disk_auditor.sh       # Disk and Permission Auditor
├── script4_log_analyzer.sh       # Log File Analyzer
├── script5_manifesto.sh          # Open Source Manifesto Generator
└── README.md                     # This file
```

---

## Scripts

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a formatted welcome screen with system information: Linux distribution, kernel version, current user, home directory, uptime, date/time, and the open-source license governing the OS.

**Shell concepts used:** Variables, command substitution `$()`, `echo` formatting, `uname`, `whoami`, `date`, `uptime`

**Run:**
```bash
bash script1_system_identity.sh
```

**Expected output:**
```
============================================================
       Open Source Audit — System Identity Report
============================================================
  Student      : Devanshi Sharma (24BAI10556)
  Software     : Python
============================================================
  Hostname     : your-machine
  Distribution : Ubuntu 22.04.3 LTS
  Kernel       : 6.2.0-39-generic
  User         : Devanshi
  Home Dir     : /home/Devanshi
  Uptime       : up 3 hours, 12 minutes
  Date/Time    : Thursday, 26 March 2026  10:30:00
  OS License   : GPL v2 (Linux Kernel)
  Lang License : PSF License v2 (Python)
...
```

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether a specified package is installed on the system, retrieves its version and package manager details, and prints a philosophy note about the package using a `case` statement.

**Shell concepts used:** `if-then-else`, `case` statement, `which`, `dpkg -l`, `rpm -qi`, pipe with `grep`, `awk`, default argument `${1:-"python3"}`

**Run:**
```bash
# Default (inspects python3)
bash script2_package_inspector.sh

# Inspect a specific package
bash script2_package_inspector.sh git
bash script2_package_inspector.sh firefox
bash script2_package_inspector.sh vlc
```

**Dependencies:** `dpkg` (Debian/Ubuntu) or `rpm` (Fedora/RHEL)

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_auditor.sh`

Loops through a list of important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/usr/lib`, `/opt`) and reports each directory's size, permissions, owner, and group. Also checks Python-specific library directories.

**Shell concepts used:** `for` loop, bash arrays `()`, `ls -ld`, `du -sh`, `awk`, `cut`, `-d` directory test, `shopt -s nullglob`, `printf` for aligned output

**Run:**
```bash
bash script3_disk_auditor.sh
```

> **Note:** Some directories (e.g., `/var/log`) may require `sudo` for accurate size reporting:
> ```bash
> sudo bash script3_disk_auditor.sh
> ```

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts how many lines contain a specified keyword (default: `error`), prints a summary with percentage, and displays the last 5 matching lines. Includes a retry mechanism if the file is empty or missing.

**Shell concepts used:** `while IFS= read -r` loop, `if-then`, counter variables `$((COUNT + 1))`, command-line arguments `$1`/`$2`, default argument `${2:-error}`, do-while retry pattern, `grep -iq`, `tail`, `wc -l`

**Run:**
```bash
# Analyse syslog for the keyword "error" (default)
bash script4_log_analyzer.sh /var/log/syslog

# Analyse auth.log for "failed"
bash script4_log_analyzer.sh /var/log/auth.log failed

# Analyse any log for a custom keyword
bash script4_log_analyzer.sh /var/log/kern.log warning
```

**Common log file locations:**

| System | Log File |
|--------|----------|
| Ubuntu/Debian | `/var/log/syslog` |
| Fedora/RHEL | `/var/log/messages` |
| Auth events | `/var/log/auth.log` |
| Kernel events | `/var/log/kern.log` |

> Some log files require `sudo`:
> ```bash
> sudo bash script4_log_analyzer.sh /var/log/auth.log failed
> ```

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto.sh`

Interactively asks the user three questions and composes a personalised open-source philosophy paragraph, saving it to a `.txt` file named `manifesto_<username>.txt`.

**Shell concepts used:** `read -p` for interactive input, string concatenation with `+=`, file output with `>` (overwrite) and `>>` (append), `date` command, `cat` to display output, alias concept demonstrated via comment

**Run:**
```bash
bash script5_manifesto.sh
```

**Interactive prompts:**
```
1. Name one open-source tool you use every day:
2. In one word, what does 'freedom' mean to you?
3. Name one thing you would build and share freely:
```

**Output file:** `manifesto_<yourusername>.txt` (created in the current directory)

---

## Setup and Dependencies

### Requirements
- **OS:** Any Linux distribution (tested on Ubuntu 22.04, Fedora 38)
- **Shell:** Bash 4.0 or later (`bash --version`)
- **Python 3** installed for Script 2 default behaviour

### Make scripts executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto.sh
```

### Run all scripts in sequence
```bash
bash script1_system_identity.sh
bash script2_package_inspector.sh python3
bash script3_disk_auditor.sh
bash script4_log_analyzer.sh /var/log/syslog error
bash script5_manifesto.sh
```

### Virtual machine setup (if no Linux machine available)
1. Download VirtualBox: [virtualbox.org](https://www.virtualbox.org)
2. Download Ubuntu 22.04 ISO: [ubuntu.com/download](https://ubuntu.com/download)
3. Create a new VM, attach the ISO, and install Ubuntu
4. Clone this repository inside the VM:
   ```bash
   git clone https://github.com/[yourusername]/oss-audit-[rollnumber].git
   cd oss-audit-[rollnumber]
   ```

---

## Software Audited: Python

| Attribute | Details |
|-----------|---------|
| Full name | Python Programming Language |
| Version | 3.x (CPython reference implementation) |
| License | PSF License v2 |
| Created | 1991 by Guido van Rossum |
| Governed by | Python Software Foundation (PSF) |
| Source code | [github.com/python/cpython](https://github.com/python/cpython) |
| Category | General-purpose programming language |

Python was chosen for this audit because it represents the full spectrum of open-source values: it was created to solve a real problem (the inaccessibility of programming tools), developed entirely in the open, governed democratically through the PEP process, and has enabled an ecosystem of hundreds of thousands of packages that power modern science, AI, and web infrastructure.

---

## Academic Integrity

All report content is written in my own words. Shell scripts are original work. Code was tested on a Linux system before submission. AI tools were used only to understand concepts, not to write the report.

---

## References

- Python Software Foundation: [python.org](https://python.org)
- PSF License: [python.org/psf/license](https://python.org/psf/license)
- CPython on GitHub: [github.com/python/cpython](https://github.com/python/cpython)
- GNU Free Software Definition: [gnu.org/philosophy/free-sw.html](https://gnu.org/philosophy/free-sw.html)
- The Linux Command Line (Shotts): [linuxcommand.org](https://linuxcommand.org)
- GNU Bash Manual: [gnu.org/software/bash/manual](https://gnu.org/software/bash/manual)
