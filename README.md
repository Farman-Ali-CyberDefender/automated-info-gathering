# Automated Information Gathering Tool Selection Script (Tool-Trunk)

A Bash-based automation script that streamlines cybersecurity reconnaissance and information gathering by providing a simple, menu-driven interface to run five popular security tools against a target URL.



---

## Project Overview

- **Objective:** Automate the selection and execution of information-gathering tools via a single interactive Bash script.
- **Language:** Bash Shell Scripting
- **Environment:** Kali Linux (or any Debian/Ubuntu-based Linux environment with the required tools installed)

---

## Tools Included

1. **Nmap (`nmap`)** — Network scanning tool to discover open ports, running services, and potential vulnerabilities.
2. **Sublist3r (`sublist3r`)** — Subdomain enumeration tool to gather subdomains related to a target domain and map the attack surface.
3. **Nikto (`nikto`)** — Web server vulnerability scanner to identify known server misconfigurations and dangerous files.
4. **Wafw00f (`wafw00f`)** — Web Application Firewall (WAF) fingerprinting toolkit to detect if a target is protected by a WAF.
5. **SQLMap (`sqlmap`)** — Automated SQL injection detection and testing tool.

---

## Script Flow

1. **Prompt for URL Input:** The user enters a target domain/URL (e.g., `example.com`).
2. **Tool Selection Menu:** Displays the five available tools (`1`–`5`).
3. **Execution:** Runs the chosen tool against the target URL and displays the output in the terminal.

---

## Usage

```bash
chmod +x scripts/project.sh
./scripts/project.sh
```

> **Disclaimer:** This script is intended strictly for educational purposes and authorized security testing only. Do not scan targets without explicit permission.

---

## Sample Output Summary

### 1. Nmap Scan (`fia.gov.pk`)
- **Tool:** Nmap 7.94SVN
- **Result:** Host up (`0.038s` latency), 2 open ports detected:
  - `80/tcp` — `open` (`http`)
  - `443/tcp` — `open` (`https`)
- **Filtered ports:** 998 TCP ports (no-response)

### 2. Wafw00f Detection (`fia.gov.pk`)
- **Tool:** WAFWOOF v2.2.0
- **Result:** Detected **FortiWeb (Fortinet) WAF** behind `https://fia.gov.pk` (2 requests).

---

## Repository Structure

```text
automated-info-gathering-script/
├── README.md
├── .gitignore
├── scripts/
│   └── project.sh
├── docs/
│   └── .gitkeep           # Place OS REPORT.pdf here
└── outputs/
    └── screenshots/
        └── .gitkeep       # Place terminal output screenshots here
```
