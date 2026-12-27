#!/bin/bash

# Linux System Administration Toolkit
# Module: System Information

# -------- VARIABLES --------

HOSTNAME=$(hostname)
CURRENT_USER=$(whoami)
OS_NAME=$(. /etc/os-release && echo "$PRETTY_NAME")
KERNEL=$(uname -r)
UPTIME=$(uptime -p)
DATE=$(date)

# -------- FUNCTIONS --------

print_line() {
    echo "========================================"
}

show_system_info() {

    print_line
    echo "       LINUX SYSTEM INFORMATION"
    print_line

    echo "Hostname        : $HOSTNAME"
    echo "Current User    : $CURRENT_USER"
    echo "Operating System: $OS_NAME"
    echo "Kernel Version  : $KERNEL"
    echo "System Uptime   : $UPTIME"
    echo "Current Date    : $DATE"

    print_line
}

check_commands() {

    echo
    echo "Checking required commands..."

    if command -v hostname >/dev/null 2>&1; then
        echo "[OK] hostname is available"
    else
        echo "[ERROR] hostname is missing"
    fi

    if command -v uname >/dev/null 2>&1; then
        echo "[OK] uname is available"
    else
        echo "[ERROR] uname is missing"
    fi
}

# -------- MAIN PROGRAM --------

show_system_info
check_commands
