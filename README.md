# 🖥️ Automated Linux System Monitoring and Log Management Using Bash and Cron

A Linux server monitoring and automation project developed using **Bash Scripting, Cron, Logrotate, and Ubuntu Linux**.

This project automates the monitoring of important Linux system resources, including CPU utilization, memory usage, disk utilization, system uptime, running processes, and system errors.

Instead of manually checking server performance, this solution uses Bash scripts to collect system information, identify resource utilization issues, generate threshold-based alerts, and maintain monitoring logs.

Cron scheduling automates the monitoring process every five minutes, while Logrotate manages older log files and maintains a controlled log history.

The project is designed to demonstrate practical Linux administration, system monitoring, shell scripting, automation, and troubleshooting skills required for Cloud and DevOps engineering roles.

---

## 📌 Project Overview

| Category | Details |
|---|---|
| Project Name | Automated Linux System Monitoring and Log Management |
| Project Type | Linux Administration / Cloud & DevOps |
| Operating System | Ubuntu Linux |
| Cloud Platform | AWS |
| Infrastructure | Amazon EC2 |
| Scripting Language | Bash |
| Automation Tool | Cron |
| Log Management | Logrotate |
| Monitoring Type | System Resource Monitoring |
| Alerting | Threshold-Based Alerts |
| Execution Frequency | Every 5 Minutes |

### 🎯 Project Objectives

The main objectives of this project are:

- Automate Linux server resource monitoring.
- Monitor CPU utilization and memory consumption.
- Track disk space and filesystem utilization.
- Monitor system uptime and load information.
- Identify top CPU-consuming processes.
- Detect system resource utilization beyond configured thresholds.
- Collect and maintain system error information.
- Automate monitoring using Cron scheduling.
- Manage monitoring logs using Logrotate.
- Gain practical experience in Linux server administration.

---

## ✨ Key Features

### 1. ⚙️ CPU Monitoring

Monitors CPU utilization and helps identify processes consuming excessive processor resources.

### 2. 🧠 Memory Monitoring

Tracks RAM utilization and helps identify memory-related performance problems.

### 3. 💾 Disk Utilization Monitoring

Checks filesystem utilization and helps identify storage-related issues before the disk becomes full.

### 4. ⏱️ System Uptime Monitoring

Tracks how long the Linux server has been running and provides information about system availability.

### 5. 🔍 Process Monitoring

Identifies CPU-consuming processes and helps administrators understand which applications are using system resources.

### 6. 🚨 Threshold-Based Alerts

Identifies resource usage that exceeds configured thresholds and records alerts for investigation.

### 7. 📋 System Error Log Collection

Collects relevant system error information to help administrators troubleshoot Linux server problems.

### 8. ⏰ Automated Monitoring with Cron

Executes the monitoring script automatically every five minutes without requiring manual execution.

### 9. 📝 Log Management with Logrotate

Rotates older monitoring logs and retains seven rotated copies to control log storage consumption.

---

# 🏗️ Project Architecture

The project uses a simple Linux monitoring architecture where Bash scripts collect system information, evaluate resource usage, generate alerts, and maintain monitoring logs.

### Architecture Diagram

```text
                  AWS CLOUD
                      |
                      v
             +-------------------+
             |    AWS EC2        |
             |                   |
             |   Ubuntu Linux    |
             +-------------------+
                      |
                      v
             +-------------------+
             |  BASH SCRIPT      |
             |  monitor.sh       |
             +-------------------+
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       CPU USAGE   MEMORY      DISK USAGE
                   USAGE
          |           |           |
          +-----------+-----------+
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       PROCESSES   UPTIME      SYSTEM ERRORS
                      |
                      v
             +-------------------+
             | THRESHOLD CHECK   |
             |                   |
             | Alert Generation  |
             +-------------------+
                      |
                      v
             +-------------------+
             |    CRON JOB       |
             | Every 5 Minutes   |
             +-------------------+
                      |
                      v
             +-------------------+
             | MONITORING LOGS   |
             |                   |
             | system_monitor    |
             | alerts.log        |
             +-------------------+
                      |
                      v
             +-------------------+
             |    LOGROTATE      |
             |                   |
             | 7 Rotated Copies  |
             +-------------------+
```

### 🔄 Project Workflow

1. An Ubuntu Linux server runs on an AWS EC2 instance.
2. The Bash monitoring script collects system resource information.
3. Linux commands retrieve CPU, RAM, disk, uptime, and process information.
4. The monitoring script evaluates system resource usage against configured thresholds.
5. If resource utilization exceeds the configured limits, an alert is generated.
6. Monitoring information is stored in `system_monitor.log`.
7. Alert information is stored in `alerts.log`.
8. Cron executes the monitoring script automatically every five minutes.
9. Logrotate manages old monitoring logs and retains seven rotated copies.

---

# 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Operating system for monitoring |
| AWS EC2 | Cloud-based Linux server |
| Bash Scripting | Automates system monitoring |
| Cron | Schedules automated monitoring |
| Linux System Commands | Collects system resource information |
| Logrotate | Rotates and manages log files |
| Git & GitHub | Version control and project hosting |

## 1. Ubuntu Linux

Ubuntu is used as the Linux operating system for executing the monitoring scripts.

It provides the environment for:
- Shell scripting.
- Process monitoring.
- Filesystem monitoring.
- System administration.
- Log management.

## 2. Bash Scripting

Bash is used to automate Linux monitoring operations.

It allows administrators to:
- Execute system commands.
- Collect system information.
- Implement conditional statements.
- Compare resource usage against thresholds.
- Generate monitoring reports.
- Automate repetitive tasks.

## 3. Cron

Cron is a Linux job scheduler.

It executes scripts automatically according to a predefined schedule.

This project uses Cron to execute the monitoring script every five minutes.

## 4. Logrotate

Logrotate is used to manage monitoring log files.

It helps:
- Rotate old logs.
- Prevent unlimited log growth.
- Maintain historical log files.
- Control storage consumption.
- Retain a configured number of rotated logs.

## 5. AWS EC2

Amazon EC2 provides a virtual Linux server in the AWS cloud.

The monitoring script runs on Ubuntu hosted on EC2, demonstrating practical cloud-based Linux administration.

---

# 📂 Project Repository Structure

```text
automated-linux-system-monitoring/
│
├── config/
│   └── Configuration files
│
├── scripts/
│   └── monitor.sh
│
├── logs/
│   ├── system_monitor.log
│   └── alerts.log
│
├── README.md
└── .gitignore
```

**Note:** The `logs/` directory and its files are generated or used during execution as documented by the project. The repository's visible root currently contains `config/` and `scripts/`; update the tree with the exact configuration filenames and any additional scripts present in your latest version.

### 📄 Important Components Explained

| Component | Responsibility |
|---|---|
| `config/` | Contains project configuration |
| `scripts/monitor.sh` | Main Linux system monitoring script |
| `logs/system_monitor.log` | Stores monitoring information |
| `logs/alerts.log` | Stores threshold-related alerts |
| `.gitignore` | Defines files Git should ignore |
| `README.md` | Project documentation |

---

# 🚀 Installation and Setup

## Prerequisites

Before starting the project, make sure you have:

- Ubuntu Linux.
- AWS account.
- An Ubuntu EC2 instance or local Ubuntu environment.
- SSH access to the server.
- Bash shell.
- Cron service.
- Logrotate utility.
- Git installed.

---

## Step 1: Launch an Ubuntu EC2 Instance

1. Sign in to the AWS Management Console.
2. Open the EC2 dashboard.
3. Launch an Ubuntu EC2 instance.
4. Select an appropriate instance type.
5. Configure the security group to allow SSH access from your trusted IP.
6. Launch the instance.
7. Connect to the instance using SSH.

Example:

```bash
ssh -i your-key.pem ubuntu@YOUR_EC2_PUBLIC_IP
```

## Step 2: Update Ubuntu Packages

Update the package list:

```bash
sudo apt update
```

Upgrade installed packages:

```bash
sudo apt upgrade -y
```

## Step 3: Install Required Linux Utilities

Install the required packages:

```bash
sudo apt install -y cron logrotate git
```

Check Bash:

```bash
bash --version
```

Check Cron:

```bash
sudo systemctl status cron
```

Check Logrotate:

```bash
logrotate --version
```

## Step 4: Clone the GitHub Repository

Clone the project:

```bash
git clone https://github.com/PranayThombre/automated-linux-system-monitoring.git
```

Navigate into the project:

```bash
cd automated-linux-system-monitoring
```

Check the files:

```bash
ls -la
```

Explore project directories:

```bash
ls -R
```

## Step 5: Give Execution Permission

Navigate to the project directory and execute:

```bash
chmod +x scripts/monitor.sh
```

This grants execute permission to the monitoring script.

Check permissions:

```bash
ls -l scripts/monitor.sh
```

---

# ⚙️ Project Execution

## 1. Run the Monitoring Script Manually

Execute:

```bash
./scripts/monitor.sh
```

This starts the Linux monitoring process.

The script collects system information and performs the monitoring operations defined in the project.

## 2. View System Monitoring Logs

Run:

```bash
cat logs/system_monitor.log
```

To continuously monitor new log entries:

```bash
tail -f logs/system_monitor.log
```

## 3. View Alert Logs

Run:

```bash
cat logs/alerts.log
```

To monitor alerts continuously:

```bash
tail -f logs/alerts.log
```

## 4. Check System Resource Utilization Manually

CPU and processes:

```bash
top
```

Memory:

```bash
free -h
```

Disk:

```bash
df -h
```

System uptime:

```bash
uptime
```

Top CPU-consuming processes:

```bash
ps aux --sort=-%cpu | head
```

These commands help verify the information collected by the monitoring script.

---

# ⏰ Automation Using Cron

Cron is one of the most important components of this project.

Instead of executing the monitoring script manually, Cron schedules the script to execute automatically every five minutes.

### Step 1: Open Crontab

```bash
crontab -e
```

### Step 2: Add the Monitoring Schedule

First, determine the absolute project path:

```bash
pwd
```

Add the following entry, replacing the path with your actual project directory:

```cron
*/5 * * * * /bin/bash /home/ubuntu/automated-linux-system-monitoring/scripts/monitor.sh
```

### Step 3: Verify Cron Jobs

```bash
crontab -l
```

### Step 4: Check Cron Service

```bash
sudo systemctl status cron
```

### Step 5: Check Cron Execution Logs

```bash
sudo grep CRON /var/log/syslog
```

### Understanding Cron Syntax

```text
* * * * * command
| | | | |
| | | | +---- Day of week
| | | +------ Month
| | +-------- Day of month
| +---------- Hour
+------------ Minute
```

### Common Cron Schedules

| Schedule | Cron Expression |
|---|---|
| Every minute | `* * * * *` |
| Every five minutes | `*/5 * * * *` |
| Every ten minutes | `*/10 * * * *` |
| Every thirty minutes | `*/30 * * * *` |
| Every hour | `0 * * * *` |
| Daily at midnight | `0 0 * * *` |

**Important:** Cron runs with a limited environment. Use absolute script paths and ensure the monitoring script has the necessary permissions and environment configuration.

---

# 📝 Log Management Using Logrotate

Logrotate is used to manage monitoring logs and prevent them from growing indefinitely.

In this project, Logrotate manages older monitoring logs and keeps seven rotated copies.

### Why Is Log Management Important?

Linux servers continuously generate logs.

Without log rotation:
- Log files can grow excessively.
- Disk space can be consumed.
- Troubleshooting becomes difficult.
- Log storage becomes harder to manage.

### Logrotate Concepts

| Concept | Description |
|---|---|
| Rotation | Creates new log files and moves older logs |
| Compression | Compresses rotated logs |
| Retention | Keeps a configured number of old logs |
| Frequency | Defines how often logs are rotated |
| Missing Logs | Controls behavior when a log file is missing |

### Check Logrotate Configuration

```bash
cat /etc/logrotate.conf
```

Check the available configuration directory:

```bash
ls /etc/logrotate.d/
```

To inspect the project's actual Logrotate configuration, refer to the configuration file included in the repository.

### Test Logrotate Configuration

```bash
sudo logrotate -d /etc/logrotate.conf
```

The `-d` option performs a debug run without making the normal rotation changes.

---

# 📊 Monitoring Capabilities

| Metric | Monitoring Purpose |
|---|---|
| CPU Utilization | Identifies high CPU consumption |
| Memory Usage | Detects high RAM utilization |
| Disk Utilization | Identifies filesystem storage issues |
| System Uptime | Tracks server availability |
| Running Processes | Identifies resource-consuming processes |
| System Errors | Helps investigate system problems |
| Threshold Alerts | Identifies abnormal resource utilization |

### Understanding Threshold-Based Monitoring

Threshold-based monitoring compares collected system metrics against predefined limits.

For example, suppose an administrator configures a disk utilization threshold of 80%.

| Disk Usage | Monitoring Status |
|---|---|
| 40% | Normal |
| 65% | Normal |
| 85% | Alert |
| 95% | Critical condition requiring investigation |

These percentages are illustrative examples, not claims about the project's configured thresholds.

The actual threshold values should be taken from your configuration files.

---

# 🧪 Testing and Verification

Use the following commands to verify that the monitoring system is working correctly.

### 1. Verify CPU Usage

```bash
top
```

### 2. Verify Memory Usage

```bash
free -h
```

### 3. Verify Disk Usage

```bash
df -h
```

### 4. Verify System Uptime

```bash
uptime
```

### 5. Verify Running Processes

```bash
ps aux
```

### 6. Verify Monitoring Logs

```bash
cat logs/system_monitor.log
```

### 7. Verify Alert Logs

```bash
cat logs/alerts.log
```

### 8. Verify Cron Scheduling

```bash
crontab -l
```

### 9. Verify Logrotate

```bash
sudo logrotate -d /etc/logrotate.conf
```

---
![](screenshots/08-automation-cron-job.png)

If you find this project useful, consider giving the repository a star!
