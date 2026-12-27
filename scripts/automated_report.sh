#!/bin/bash

# Linux System Administration Toolkit
# Module: Automated System Reporting

# -------- PROJECT DIRECTORIES --------

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

REPORT_DIR="$PROJECT_DIR/reports"
LOG_DIR="$PROJECT_DIR/logs"

mkdir -p "$REPORT_DIR" "$LOG_DIR"

# -------- REPORT FILE --------

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

REPORT_FILE="$REPORT_DIR/system_report_$TIMESTAMP.txt"
LOG_FILE="$LOG_DIR/automation.log"

# -------- LOGGING FUNCTION --------

log_message() {

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"

}

# -------- GENERATE REPORT --------

generate_report() {

    {
        echo "========================================"
        echo "       AUTOMATED SYSTEM HEALTH REPORT"
        echo "========================================"

        echo
        echo "Generated On: $(date)"
        echo "Hostname: $(hostname)"
        echo "Current User: $(whoami)"
        echo "Operating System: $(. /etc/os-release && echo "$PRETTY_NAME")"
        echo "Kernel: $(uname -r)"
        echo "Uptime: $(uptime -p)"

        echo
        echo "========== MEMORY INFORMATION =========="

        free -h

        echo
        echo "========== DISK INFORMATION =========="

        df -h

        echo
        echo "========== TOP CPU PROCESSES =========="

        ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6

        echo
        echo "========== NETWORK INFORMATION =========="

        ip -brief address

        echo
        echo "========== ROUTING INFORMATION =========="

        ip route

        echo
        echo "========================================"
        echo "             REPORT COMPLETE"
        echo "========================================"

    } > "$REPORT_FILE"

}

# -------- MAIN EXECUTION --------

if generate_report; then

    log_message "SUCCESS: Report generated at $REPORT_FILE"

    echo "System report generated successfully."
    echo "Location: $REPORT_FILE"

else

    log_message "ERROR: Report generation failed."

    echo "Unable to generate system report."

    exit 1

fi


