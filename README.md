# OSS Audit — Python Programming Language

**Student:** Rahul Malik  
**Registration Number:** 24BAI10816  
**Course:** Open Source Software (NGMC)  
**Repository:** `oss-audit-24BAI10816`  
**Software Audited:** Python Programming Language  
**License:** PSF License v2 (Python Software Foundation)

---

## About This Project

This repository contains the complete submission for the Open Source Audit capstone project. The audit covers the origin, philosophy, Linux footprint, FOSS ecosystem, and a critical comparison of the **Python Programming Language** against its closest proprietary alternative (MATLAB).

The project includes:
- A 15-page written report (PDF) covering Units 1–5
- Five shell scripts demonstrating practical Linux and shell scripting skills

---

## Repository Structure

```
oss-audit-24BAI10816/
├── README.md                                        # This file
├── OpenSourceAudit_Python_RahulMalik_24BAI10816.pdf # Full project report
├── script1_system_identity.sh                       # System Identity Report
├── script2_package_inspector.sh                     # FOSS Package Inspector
├── script3_disk_permission_auditor.sh               # Disk and Permission Auditor
├── script4_log_analyzer.sh                          # Log File Analyzer
└── script5_manifesto_generator.sh                   # Open Source Manifesto Generator
```

---

## Script Descriptions

### Script 1 — System Identity Report (`script1_system_identity.sh`)
Displays a formatted banner with the Linux distribution name, kernel version, logged-in user, home directory, system uptime, current date/time, OS license, and installed Python version.  
**Concepts used:** Variables, `echo`, command substitution `$()`, `uname`, `uptime`, `date`, `whoami`.

### Script 2 — FOSS Package Inspector (`script2_package_inspector.sh`)
Loops through a list of key open-source packages (`python3`, `git`, `vim`, `curl`, `gcc`), checks whether each is installed using `dpkg` or `rpm`, prints version and license info, and outputs a philosophy note about each package using a `case` statement.  
**Concepts used:** `for` loop over array, `if-then-else`, `dpkg -l` / `rpm -qi`, `grep` with pipe, `case` statement.

### Script 3 — Disk and Permission Auditor (`script3_disk_permission_auditor.sh`)
Iterates over important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and reports permissions, owner, group, and disk usage for each. Includes a dedicated section auditing Python installation paths.  
**Concepts used:** `for` loop, `du -sh`, `ls -ld`, `awk`, `-d` and `-e` file test operators.

### Script 4 — Log File Analyzer (`script4_log_analyzer.sh`)
Reads a log file line by line, counts how many lines contain a given keyword (default: `error`), and prints the last 5 matching lines. Accepts the log file path and keyword as command-line arguments.  
**Concepts used:** `while IFS= read -r` loop, `if-then` inside loop, counter with `$(())`, `$1`/`$2` arguments, `grep -i`, `tail`.

### Script 5 — Open Source Manifesto Generator (`script5_manifesto_generator.sh`)
Interactively asks the user three questions and generates a personalised open-source philosophy statement, saving it to `manifesto_<username>.txt`. Also demonstrates the alias concept in a comment.  
**Concepts used:** `read -p` for user input, heredoc `<< EOF`, string concatenation, writing to file with `>`, `date`, `cat`.

---

## How to Run the Scripts on Linux

### Step 1 — Clone the repository
```bash
git clone https://github.com/<your-username>/oss-audit-24BAI10816.git
cd oss-audit-24BAI10816
```

### Step 2 — Make all scripts executable
```bash
chmod +x script*.sh
```

### Step 3 — Run each script

**Script 1 — System Identity Report**
```bash
./script1_system_identity.sh
```

**Script 2 — FOSS Package Inspector**
```bash
./script2_package_inspector.sh
```

**Script 3 — Disk and Permission Auditor**
```bash
./script3_disk_permission_auditor.sh
```

**Script 4 — Log File Analyzer**
```bash
# Basic usage (searches for 'error' by default)
./script4_log_analyzer.sh /var/log/syslog

# With custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On systems without /var/log/syslog, try:
./script4_log_analyzer.sh /var/log/auth.log
./script4_log_analyzer.sh /var/log/messages
```

**Script 5 — Open Source Manifesto Generator**
```bash
./script5_manifesto_generator.sh
# Follow the interactive prompts
# Output saved to: manifesto_<your-username>.txt
```

---

## Dependencies

| Script | Dependencies |
|---|---|
| script1 | `bash`, `uname`, `uptime`, `date`, `whoami`, `python3` |
| script2 | `bash`, `dpkg` (Debian/Ubuntu) or `rpm` (Red Hat/Fedora) |
| script3 | `bash`, `ls`, `du`, `awk`, `python3` |
| script4 | `bash`, `grep`, `tail` |
| script5 | `bash`, `date`, `cat` |

All dependencies are standard utilities available on any Linux distribution. No additional installation is required.

---

## Tested On

- Ubuntu 22.04 LTS
- Debian 12 (Bookworm)
- Fedora 39

---

## License

This project is submitted for academic evaluation at VIT Bhopal. All shell scripts are original work by Rahul Malik (24BAI10816).
