
# Automated Linux System Monitoring and Log Management Using Bash and Cron

## Project Overview

This project automates Linux server monitoring using Bash scripting
and Cron scheduling.

It monitors CPU utilization, memory usage, disk utilization,
system uptime, running processes and system errors.

## Technologies Used

- Ubuntu Linux
- Bash Scripting
- Cron
- Linux System Commands
- Logrotate
- AWS EC2

## Features

- Automated CPU monitoring
- Automated memory monitoring
- Disk utilization monitoring
- System uptime tracking
- Top CPU-consuming process monitoring
- Threshold-based alerts
- System error log collection
- Automated monitoring using Cron
- Log rotation and management

## Project Architecture

Ubuntu EC2 Instance
       |
       v
Bash Monitoring Script
       |
       v
CPU / RAM / Disk / Processes
       |
       v
Threshold-Based Alert System
       |
       v
Cron Scheduler
       |
       v
Monitoring Logs and Reports

## Execution

Run the monitoring script:

    ./scripts/monitor.sh

View monitoring logs:

    cat logs/system_monitor.log

View alerts:

    cat logs/alerts.log

View scheduled Cron jobs:

    crontab -l

## Automation

The monitoring script executes automatically
every five minutes using Cron.

## Log Management

Logrotate manages old monitoring logs and
keeps seven rotated copies.

## Learning Outcomes

- Linux system administration
- Bash scripting
- Cron job scheduling
- Resource monitoring
- Linux log management
- Automation
- Troubleshooting
