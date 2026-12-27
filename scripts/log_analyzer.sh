#!/bin/bash

# Linux System Administration Toolkit
# Module: Log Analysis

# -------- CHECK LOG FILE --------

get_log_file() {

    if [[ -f /var/log/syslog ]]; then
        echo "/var/log/syslog"

    elif [[ -f /var/log/messages ]]; then
        echo "/var/log/messages"

    elif [[ -f /var/log/dpkg.log ]]; then
        echo "/var/log/dpkg.log"

    else
        echo ""
    fi
}


# -------- VIEW RECENT LOGS --------

show_recent_logs() {

    log_file=$(get_log_file)

    echo
    echo "========== RECENT LOG ENTRIES =========="

    if [[ -n "$log_file" ]]; then

        echo "Source: $log_file"
        tail -n 20 "$log_file"

    else
        echo "No supported traditional log file found."
    fi
}


# -------- SEARCH ERRORS --------

search_errors() {

    echo
    echo "========== ERROR SEARCH =========="

    log_file=$(get_log_file)

    if [[ -z "$log_file" ]]; then
        echo "No supported log file found."
        return
    fi

    echo "Searching: $log_file"

    if ! grep -in "error" "$log_file" | tail -20; then
        echo "No matching error entries found."
    fi
}


# -------- SEARCH WARNINGS --------

search_warnings() {

    echo
    echo "========== WARNING SEARCH =========="

    log_file=$(get_log_file)

    if [[ -z "$log_file" ]]; then
        echo "No supported log file found."
        return
    fi

    echo "Searching: $log_file"

    if ! grep -in "warning" "$log_file" | tail -20; then
        echo "No matching warning entries found."
    fi
}


# -------- SYSTEM JOURNAL --------

show_journal() {

    echo
    echo "========== SYSTEM JOURNAL =========="

    if command -v journalctl >/dev/null 2>&1; then

        if journalctl --no-pager -n 20; then
            echo
            echo "Journal query completed."
        else
            echo "Unable to read system journal."
        fi

    else
        echo "journalctl is not installed."
    fi
}


# -------- FAILED SERVICES --------

show_failed_services() {

    echo
    echo "========== FAILED SYSTEM SERVICES =========="

    if ! command -v systemctl >/dev/null 2>&1; then
        echo "systemctl is unavailable."
        return
    fi

    if systemctl --failed --no-pager; then
        echo
        echo "Service status query completed."
    else
        echo "Unable to retrieve service information."
    fi
}


# -------- MAIN MENU --------

while true
do

    echo
    echo "========================================"
    echo "            LOG ANALYZER"
    echo "========================================"

    echo "1. View Recent Log Entries"
    echo "2. Search for Errors"
    echo "3. Search for Warnings"
    echo "4. View System Journal"
    echo "5. Check Failed Services"
    echo "6. Return to Main Menu"

    echo "========================================"

    read -r -p "Enter choice: " choice

    case "$choice" in

        1)
            show_recent_logs
            ;;

        2)
            search_errors
            ;;

        3)
            search_warnings
            ;;

        4)
            show_journal
            ;;

        5)
            show_failed_services
            ;;

        6)
            break
            ;;

        *)
            echo "Invalid choice."
            ;;

    esac

done

