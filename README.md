# Linux System Administration & Monitoring Toolkit 🐧

A Linux-based toolkit built using Bash scripting to simplify everyday system administration and monitoring tasks.

This project started as a way to put my Linux command-line knowledge into practice. Instead of just learning commands individually, I wanted to build something that brings them together into a single utility.

The toolkit includes scripts for checking system information, monitoring resources, inspecting processes, troubleshooting network issues, auditing users, analysing logs and generating automated system reports.

I'm developing this project on **Ubuntu using WSL2** as part of my journey into Linux and DevOps.

---

## What does it do?

The project has a central menu from which different utilities can be accessed. Each module is also available as an individual Bash script.

### 1. System Information

Displays basic information about the Linux environment.

- Hostname and current user
- Operating system and kernel version
- System uptime
- Current date and time
- Checks for required system commands

### 2. Resource Monitoring

Provides a basic overview of system resource utilisation.

- CPU usage calculated using `/proc/stat`
- RAM usage using `/proc/meminfo`
- Total and available memory
- Disk space and filesystem utilisation

### 3. Process Monitoring

Helps identify and inspect running processes.

- Display processes consuming the most CPU
- Find memory-intensive processes
- Search for processes by name
- Inspect individual processes using their PID
- View process ownership and status

### 4. Network Diagnostics

A collection of basic network troubleshooting utilities.

- Check internet connectivity using `ping`
- Display network interfaces and IP addresses
- View routing information
- Perform DNS lookups
- Check website HTTP connectivity using `curl`
- Display listening TCP and UDP ports

### 5. User and Group Audit

Provides information about users and groups configured on the system.

- Display current user and group information
- List regular user accounts
- View system groups
- Check sudo group membership
- Display login sessions
- Inspect individual user accounts

### 6. Log Analysis

Helps inspect available system logs and identify potential issues.

- View recent log entries
- Search logs for errors and warnings
- Inspect system journal using `journalctl`
- Check failed system services

### 7. Automated System Reports

Generates system health reports and records automation activity.

- Collect system information
- Capture memory and disk statistics
- Identify CPU-intensive processes
- Record network interface and routing information
- Save timestamped reports
- Maintain an automation execution log
- Schedule recurring reports using Cron

---

## Project Structure

The project is organised into separate scripts so that each functionality can be maintained and executed independently.

```text
linux-system-admin-toolkit/
│
├── scripts/
│   ├── main.sh
│   ├── system_info.sh
│   ├── resource_monitor.sh
│   ├── process_monitor.sh
│   ├── network_check.sh
│   ├── user_audit.sh
│   ├── log_analyzer.sh
│   └── automated_report.sh
│
├── logs/
├── config/
├── reports/
├── docs/
│
├── README.md
└── .gitignore
```

The `main.sh` script acts as the entry point and connects the individual modules through an interactive menu.

Generated reports and logs are stored separately from the source code.

---

## Getting Started

### Requirements

- Ubuntu or another compatible Linux distribution
- Bash
- Git
- Standard Linux command-line utilities
- `curl` for HTTP connectivity checks
- Cron for scheduled automation

Some log and service monitoring features depend on system configuration and permissions.

### Clone the repository

```bash
git clone https://github.com/Aryan-2028/linux-system-admin-toolkit.git
```

Navigate to the project:

```bash
cd linux-system-admin-toolkit
```

Give execution permissions to the scripts:

```bash
chmod +x scripts/*.sh
```

Run the toolkit:

```bash
./scripts/main.sh
```

### Running individual modules

Each script can also be executed independently.

```bash
./scripts/system_info.sh
./scripts/resource_monitor.sh
./scripts/process_monitor.sh
./scripts/network_check.sh
./scripts/user_audit.sh
./scripts/log_analyzer.sh
./scripts/automated_report.sh
```

---

## Automated Reports

One of the features I wanted to implement was automatic system report generation.

The automation script collects information about the machine and saves it in a timestamped report.

Reports include:

- System and kernel information
- Memory usage
- Disk utilisation
- Top CPU-consuming processes
- Network interfaces
- Routing information

Reports are saved inside the `reports/` directory, while execution records are maintained in `logs/automation.log`.

### Scheduling with Cron

Reports can be generated automatically using Cron.

Open the Cron editor:

```bash
crontab -e
```

For example, to generate a report every five minutes:

```cron
*/5 * * * * /bin/bash /absolute/path/to/scripts/automated_report.sh
```

View scheduled jobs:

```bash
crontab -l
```

---

## Concepts and Commands Used

Some of the Linux commands and concepts used throughout the project:

| Area | Commands and concepts |
|---|---|
| System information | `uname`, `hostname`, `uptime`, `whoami` |
| File management | `ls`, `cat`, `mkdir`, `touch`, `chmod` |
| Resource monitoring | `free`, `df`, `du`, `/proc` |
| Process management | `ps`, `top`, `pgrep`, `fuser`, `kill` |
| Networking | `ping`, `ip`, `ss`, `curl`, `getent` |
| User management | `id`, `who`, `groups`, `getent` |
| Log analysis | `grep`, `tail`, `journalctl`, `systemctl` |
| Automation | Bash scripting, Cron |
| Version control | Git and GitHub |

### Bash concepts used

- Variables and command substitution
- Functions
- Conditional statements
- Loops and case statements
- User input and positional arguments
- Exit status and error handling
- Pipes and output redirection
- File and directory handling

---

## What I Learned

Building this project helped me understand how individual Linux commands can be combined to perform useful administrative tasks.

Some of the things I got hands-on experience with include:

- Working with the Linux filesystem and permissions.
- Writing Bash scripts instead of executing commands manually.
- Reading system information directly from `/proc`.
- Understanding how Linux manages processes and users.
- Performing basic network troubleshooting.
- Working with system logs.
- Automating recurring tasks using Cron.
- Maintaining a project using Git and GitHub.

---

## What's Next?

There are several things I'd like to improve as I continue learning Linux and DevOps.

- Add configurable resource usage thresholds.
- Generate alerts when CPU, RAM or disk usage becomes high.
- Improve log filtering and analysis.
- Add log rotation and retention.
- Add better error handling across all scripts.
- Introduce automated testing.
- Explore Docker to containerise the toolkit.
- Experiment with remote Linux server monitoring.

---

## About

**Aryan Mahendru**

Electrical Engineering Student | Exploring Linux, Bash, DevOps and Software Development.

GitHub: [Aryan-2028](https://github.com/Aryan-2028)

---

*This is an ongoing learning project. I'll continue improving it as I explore more Linux administration and DevOps concepts.*
