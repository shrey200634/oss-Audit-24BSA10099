# 🛡️ Open Source Software Audit Project

## 📋 Student Details

| Field           | Details                                                                 |
|-----------------|-------------------------------------------------------------------------|
| **Name**        | Shrey Dave                                                              |
| **Reg. Number** | 24BSA10099                                                              |
| **Repository**  | [oss-Audit-24BSA10099](https://github.com/shrey200634/oss-Audit-24BSA10099.git) |

---

## 🔍 Chosen Software — Git (Version Control System)

**Git** is a free and open-source distributed version control system created by **Linus Torvalds** in 2005.  
It is licensed under the **GNU General Public License v2 (GPLv2)** and is the backbone of modern collaborative software development.

---

## 📂 Project Structure

```
oss-Audit-24BSA10099/
├── README.md                       # Project documentation
├── script1_system_info.sh          # System information & environment audit
├── script2_package_inspector.sh    # Package installation check & details
├── script3_disk_audit.sh           # Disk usage & directory permission audit
├── script4_log_analyzer.sh         # Log file keyword analyzer
└── script5_manifesto.sh            # Open-source manifesto generator
```

---

## 🛠️ Scripts Overview

### Script 1 — `script1_system_info.sh`
Gathers and displays system-level information including OS, kernel version, uptime, current user, and the audited software details.

### Script 2 — `script2_package_inspector.sh`
Checks whether the chosen open-source package (`git`) is installed on the system, shows its version and description, and provides context about it.

### Script 3 — `script3_disk_audit.sh`
Audits key system directories for disk usage, ownership, and permissions. Also checks for Git-related configuration files.

### Script 4 — `script4_log_analyzer.sh`
Reads a given log file, searches for a keyword (default: `error`), counts occurrences, and displays the last few matching lines with context.

### Script 5 — `script5_manifesto.sh`
An interactive script that asks the user about their views on open source and generates a personalized manifesto text file.

---

## 🚀 How to Run

```bash
# Step 1: Clone the repository
git clone https://github.com/shrey200634/oss-Audit-24BSA10099.git
cd oss-Audit-24BSA10099

# Step 2: Make all scripts executable
chmod +x *.sh

# Step 3: Run any script
./script1_system_info.sh
./script2_package_inspector.sh
./script3_disk_audit.sh
./script4_log_analyzer.sh /var/log/syslog error
./script5_manifesto.sh
```

---

## 📜 License

This project references **Git**, which is released under the [GNU GPLv2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html) license.

---

> **Shrey Dave** | 24BSA10099 | Open Source Software Audit
