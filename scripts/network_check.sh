#!/bin/bash

# Linux System Administration Toolkit
# Module: Network Diagnostics

# -------- INTERNET CONNECTIVITY --------

check_connectivity() {

    echo
    echo "========== INTERNET CONNECTIVITY =========="

    if ping -c 4 -W 2 1.1.1.1; then
        echo "[OK] Network connectivity detected."
    else
        echo "[ERROR] Unable to reach 1.1.1.1."
    fi
}


# -------- IP INFORMATION --------

show_ip_info() {

    echo
    echo "========== NETWORK INTERFACES =========="

    ip -brief address

    echo
    echo "========== ROUTING TABLE =========="

    ip route
}


# -------- DNS LOOKUP --------

dns_lookup() {

    read -r -p "Enter domain name: " domain

    if [[ ! "$domain" =~ ^[a-zA-Z0-9.-]+$ ]]; then
        echo "[ERROR] Invalid domain format."
        return
    fi

    echo
    echo "========== DNS LOOKUP =========="

    if getent ahosts "$domain"; then
        echo "[OK] DNS resolution successful."
    else
        echo "[ERROR] DNS resolution failed."
    fi
}


# -------- HTTP CONNECTIVITY --------

check_http() {

    read -r -p "Enter website (example.com): " website

    if [[ ! "$website" =~ ^[a-zA-Z0-9.-]+$ ]]; then
        echo "[ERROR] Invalid website format."
        return
    fi

    echo
    echo "========== HTTP CONNECTIVITY =========="

    http_status=$(curl -sS -o /dev/null \
        -w "%{http_code}" \
        --connect-timeout 5 \
        --max-time 10 \
        "https://$website")

    curl_status=$?

    if (( curl_status == 0 )); then
        echo "HTTP Status Code: $http_status"
        echo "[OK] Website responded successfully."
    else
        echo "[ERROR] Unable to establish HTTP connection."
    fi
}


# -------- LISTENING PORTS --------

show_ports() {

    echo
    echo "========== LISTENING PORTS =========="

    ss -tuln
}


# -------- MAIN MENU --------

while true
do

    echo
    echo "========================================"
    echo "         NETWORK DIAGNOSTICS"
    echo "========================================"

    echo "1. Check Internet Connectivity"
    echo "2. Show IP and Routing Information"
    echo "3. DNS Lookup"
    echo "4. HTTP Connectivity Test"
    echo "5. Show Listening Ports"
    echo "6. Return to Main Menu"

    echo "========================================"

    read -r -p "Enter choice: " choice

    case "$choice" in

        1)
            check_connectivity
            ;;

        2)
            show_ip_info
            ;;

        3)
            dns_lookup
            ;;

        4)
            check_http
            ;;

        5)
            show_ports
            ;;

        6)
            break
            ;;

        *)
            echo "Invalid choice."
            ;;

    esac

done
