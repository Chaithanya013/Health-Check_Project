
# 🩺 System Health Check Script

## 📖 Overview
This project provides a simple Bash script named **`healthcheck.sh`** that collects key system health information and logs it into a file named `healthlog.txt` with a timestamp.  
It’s ideal for basic system monitoring or DevOps practice.

---

## ⚙️ Features
- ✅ Displays **current date and time**
- ✅ Shows **system uptime**
- ✅ Captures **CPU load**
- ✅ Lists **memory usage** (`free -m`)
- ✅ Displays **disk usage** (`df -h`)
- ✅ Lists **top 5 memory-consuming processes**
- ✅ Checks if important services (`nginx`, `ssh`) are running
- ✅ Logs everything to `healthlog.txt` with a timestamp

---

## 🧰 Requirements
- Linux-based system (Ubuntu, Debian, etc.)
- `bash` shell
- Basic utilities: `uptime`, `top`, `free`, `df`, `ps`, `systemctl`

---

## 🚀 How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/healthcheck-script.git
   cd healthcheck-script
   ```

2. Make the script executable:
   ```bash
   chmod +x healthcheck.sh
   ```

3. Run the script:
   ```bash
   ./healthcheck.sh
   ```

4. Check the output:
   ```bash
   cat healthlog.txt
   ```

---

## 📝 Sample Output
A log entry will look like this:
```
System Health Report - 2025-10-29 11:25:36
CPU Load: load average: 0.32, 0.28, 0.25
...
```

---

## 💡 Customization
You can modify the script to:
- Add new services to monitor (edit the `for service in ...` loop)
- Send alerts via email or Slack (using `mail` or `curl`)
- Schedule it as a cron job for automation

---

## 👨‍💻 Author
**Chaithanya**  
DevOps Enthusiast | System Automation Learner

---

## 🧾 License
This project is open-source under the **MIT License**.
