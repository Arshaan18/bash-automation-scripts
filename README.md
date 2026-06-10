# Bash Automation Scripts Suite 🤖

## 📌 Project Overview
A collection of production-ready Bash automation scripts for DevOps server management. These scripts automate common tasks that DevOps engineers perform daily.

## 📁 Scripts Included

| Script | Purpose | Schedule |
|---|---|---|
| health_check.sh | Monitor CPU, memory, disk, top processes | Every 5 mins via cron |
| backup.sh | Auto backup files with timestamp | Daily via cron |
| service_monitor.sh | Check services, auto-restart if down | Every 5 mins via cron |
| log_cleaner.sh | Remove old logs to free disk space | Weekly via cron |
| system_info.sh | Display complete server information | On demand |

## 🛠 Tools & Technologies
- Bash Scripting
- Linux (Ubuntu 24.04)
- AWS EC2
- Cron Jobs (task scheduling)
- Linux commands: find, grep, awk, df, free, top, ps, systemctl

## 🚀 How to Use
chmod +x *.sh
./health_check.sh

## ⏰ Cron Schedule
*/5 * * * * /home/ubuntu/bash-scripts/health_check.sh
0 2 * * * /home/ubuntu/bash-scripts/backup.sh
0 0 * * 0 /home/ubuntu/bash-scripts/log_cleaner.sh

## 👨‍💻 Author
Arshaan Shaikh — Fresher Cloud & DevOps Engineer
[LinkedIn](https://www.linkedin.com/in/arshaan-shaikh-95b61a227) | [GitHub](https://github.com/Arshaan18)
