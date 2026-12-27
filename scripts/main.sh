#!/bin/bash

# Linux System Administration Toolkit
# Main Menu

# Find the directory containing this script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

show_menu() {

    echo
    echo "========================================"
    echo "      LINUX SYSTEM ADMIN TOOLKIT"
    echo "========================================"

    echo "1. System Information"
    echo "2. Resource Monitoring"
    echo "3. Process Monitoring "
    echo "4. Network Diagnostics "
    echo "5. Audit Diagnostics"
    echo "7. Generate Automated System Report"
echo "8. Exit"

    echo "========================================"
}

while true
do

    show_menu

    read -r -p "Enter your choice: " choice

    case $choice in

        1)
            "$SCRIPT_DIR/system_info.sh"
            ;;

	2)
    	    "$SCRIPT_DIR/resource_monitor.sh"
            ;;
        3)
            "$SCRIPT_DIR/process_monitor.sh"
            ;;
           

        4)
    "$SCRIPT_DIR/network_check.sh"
    ;;

        5)
    "$SCRIPT_DIR/user_audit.sh"
    ;;
6)
    "$SCRIPT_DIR/log_analyzer.sh"
    ;;

7)
    "$SCRIPT_DIR/automated_report.sh"
    ;;
8)
    echo "Exiting Linux System Admin Toolkit..."
    exit 0
    ;;
        *)
            echo "Invalid choice. Please try again."
            ;;

    esac

done
x
