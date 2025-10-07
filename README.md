# 🛠 logscan.sh — Lightweight Linux Log Scanner

A simple shell tool to scan Linux system logs for critical keywords. Ideal for sysadmins, educators, and learners who want to understand log parsing with `grep` and `awk`.

---

## 📸 Workflow Preview

### 🔧 Script Setup

![Main Code](./images/main_code.png)

This image shows the core logic of `logscan.sh`:
- Input validation
- Regex-based filtering with `grep -E`
- Clean output formatting using `awk`

---

### 🚀 Execution Example

![Setup and Execution](./images/setup_and_execution.png)

Here, the tool is run against `/var/log/syslog` with the keywords `"ERROR|CRITICAL"`, producing a filtered summary of relevant log entries.

---

## 📦 Installation

```bash
git clone https://github.com/AdelLilly/logscan.sh.git
cd logscan.sh
chmod +x logscan.sh
```

## Usage

```bash
./logscan.sh /var/log/syslog "ERROR|CRITICAL"
```

- **Parameters**:
  - Path to the log file (e.g., `/var/log/syslog`)
  - Keywords to search for (e.g., `"ERROR|CRITICAL"`)
- **Output**: Filtered log entries containing the specified keywords.

## 🛠️ Requirements
- A Unix-like operating system (Linux, macOS)
- Basic shell environment with `bash`, `grep`, and `awk`