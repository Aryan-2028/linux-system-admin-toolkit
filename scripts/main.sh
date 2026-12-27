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
    echo "2. Resource Monitoring (Coming Soon)"
    echo "3. Process Monitoring (Coming Soon)"
    echo "4. Network Diagnostics (Coming Soon)"
    echo "5. Exit"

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
            echo "Resource monitoring module is under development."
            ;;

        3)
            echo "Process monitoring module is under development."
            ;;

        4)
            echo "Network diagnostics module is under development."
            ;;

        5)
            echo "Exiting Linux System Admin Toolkit..."
            exit 0
            ;;

        *)
            echo "Invalid choice. Please try again."
            ;;

    esac

done

