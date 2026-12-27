#!/bin/bash

# Linux System Administration Toolkit
# Module: Process Monitoring

# -------- TOP CPU PROCESSES --------

show_cpu_processes() {

    echo
    echo "========== TOP CPU PROCESSES =========="

    ps -eo pid,ppid,%cpu,%mem,comm \
    --sort=-%cpu | head -11
}


# -------- TOP MEMORY PROCESSES --------

show_memory_processes() {

    echo
    echo "========== TOP MEMORY PROCESSES =========="

    ps -eo pid,ppid,%cpu,%mem,comm \
    --sort=-%mem | head -11
}


# -------- PROCESS SEARCH --------

search_process() {

    read -r -p "Enter process name: " process_name

    if [[ -z "$process_name" ]]; then
        echo "Process name cannot be empty."
        return
    fi

    echo
    echo "========== SEARCH RESULTS =========="

    if pgrep -a -x "$process_name"; then
        echo "Process search completed."
    else
        echo "No exact process name found."
    fi
}


# -------- PID INSPECTION --------

inspect_process() {

    read -r -p "Enter PID: " pid

    if [[ ! "$pid" =~ ^[0-9]+$ ]] || (( pid == 0 )); then
        echo "Invalid PID."
        return
    fi

    echo

    if ps -p "$pid" -o pid,ppid,user,stat,%cpu,%mem,comm; then
        echo
        echo "Process inspection completed."
    else
        echo "Process not found."
    fi
}


# -------- MAIN MENU --------

while true
do

    echo
    echo "========================================"
    echo "         PROCESS MONITOR"
    echo "========================================"

    echo "1. Show top CPU processes"
    echo "2. Show top memory processes"
    echo "3. Search for a process"
    echo "4. Inspect a process using PID"
    echo "5. Return to main menu"

    echo "========================================"

    read -r -p "Enter choice: " choice

    case "$choice" in

        1)
            show_cpu_processes
            ;;

        2)
            show_memory_processes
            ;;

        3)
            search_process
            ;;

        4)
            inspect_process
            ;;

        5)
            break
            ;;

        *)
            echo "Invalid choice."
            ;;

    esac

done

