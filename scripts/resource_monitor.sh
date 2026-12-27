#!/bin/bash

# Linux System Administration Toolkit
# Module: Resource Monitoring

# -------- CPU MONITORING --------

get_cpu_usage() {

    read -r cpu user nice system idle iowait irq softirq steal < /proc/stat

    idle_before=$((idle + iowait))

    total_before=$((user + nice + system + idle + iowait + irq + softirq + steal))

    sleep 1

    read -r cpu user nice system idle iowait irq softirq steal < /proc/stat

    idle_after=$((idle + iowait))

    total_after=$((user + nice + system + idle + iowait + irq + softirq + steal))

    total_diff=$((total_after - total_before))
    idle_diff=$((idle_after - idle_before))

    if (( total_diff > 0 )); then
        cpu_usage=$(( (total_diff - idle_diff) * 100 / total_diff ))
        echo "${cpu_usage}%"
    else
        echo "Unavailable"
    fi
}


# -------- RAM MONITORING --------

get_memory_usage() {

    mem_total=$(awk '/MemTotal/ {print $2}' /proc/meminfo)

    mem_available=$(awk '/MemAvailable/ {print $2}' /proc/meminfo)

    mem_used=$((mem_total - mem_available))

    mem_usage=$((mem_used * 100 / mem_total))

    mem_total_gb=$(awk -v value="$mem_total" \
        'BEGIN {printf "%.2f", value/1048576}')

    mem_used_gb=$(awk -v value="$mem_used" \
        'BEGIN {printf "%.2f", value/1048576}')

    echo "RAM Usage      : ${mem_usage}%"
    echo "RAM Used       : ${mem_used_gb} GB"
    echo "Total RAM      : ${mem_total_gb} GB"
}


# -------- DISK MONITORING --------

get_disk_usage() {

    disk_usage=$(df -P / | awk 'NR==2 {print $5}')
    disk_total=$(df -hP / | awk 'NR==2 {print $2}')
    disk_available=$(df -hP / | awk 'NR==2 {print $4}')

    echo "Disk Usage     : $disk_usage"
    echo "Disk Total     : $disk_total"
    echo "Disk Available : $disk_available"
}


# -------- MAIN DISPLAY --------

show_resource_report() {

    echo
    echo "========================================"
    echo "       RESOURCE MONITORING"
    echo "========================================"

    echo
    echo "CPU Usage      : $(get_cpu_usage)"

    echo
    get_memory_usage

    echo
    get_disk_usage

    echo
    echo "========================================"
}

show_resource_report

