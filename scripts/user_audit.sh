#!/bin/bash

# Linux System Administration Toolkit
# Module: User and Group Audit

# -------- CURRENT USER --------

show_current_user() {

    echo
    echo "========== CURRENT USER =========="

    whoami
    id
}


# -------- USER ACCOUNTS --------

show_users() {

    echo
    echo "========== REGULAR USER ACCOUNTS =========="

    getent passwd | awk -F: '
    $3 >= 1000 && $3 < 65534 {
        printf "Username: %-15s UID: %-8s Home: %s\n", $1, $3, $6
    }'
}


# -------- GROUP INFORMATION --------

show_groups() {

    echo
    echo "========== SYSTEM GROUPS =========="

    getent group | awk -F: '
    {
        printf "Group: %-20s GID: %-8s Members: %s\n", $1, $3, $4
    }' | head -20

    echo
    echo "Showing first 20 groups."
}


# -------- SUDO GROUP AUDIT --------

show_sudo_users() {

    echo
    echo "========== SUDO GROUP MEMBERS =========="

    if getent group sudo; then
        echo
        echo "Sudo group information displayed."
    else
        echo "Sudo group not found."
    fi
}


# -------- CURRENT LOGIN SESSIONS --------

show_logged_users() {

    echo
    echo "========== LOGGED-IN USERS =========="

    who

    if [[ -z "$(who)" ]]; then
        echo "No login sessions reported by who."
    fi
}


# -------- USER INSPECTION --------

inspect_user() {

    read -r -p "Enter username: " username

    if [[ ! "$username" =~ ^[a-zA-Z0-9_.-]+$ ]]; then
        echo "Invalid username format."
        return
    fi

    echo

    if getent passwd "$username"; then

        echo
        echo "========== USER GROUPS =========="

        id "$username"

    else
        echo "User does not exist."
    fi
}


# -------- MAIN MENU --------

while true
do

    echo
    echo "========================================"
    echo "           USER AUDIT TOOL"
    echo "========================================"

    echo "1. Show Current User"
    echo "2. List Regular User Accounts"
    echo "3. Show System Groups"
    echo "4. Show Sudo Group Members"
    echo "5. Show Logged-in Users"
    echo "6. Inspect Specific User"
    echo "7. Return to Main Menu"

    echo "========================================"

    read -r -p "Enter choice: " choice

    case "$choice" in

        1)
            show_current_user
            ;;

        2)
            show_users
            ;;

        3)
            show_groups
            ;;

        4)
            show_sudo_users
            ;;

        5)
            show_logged_users
            ;;

        6)
            inspect_user
            ;;

        7)
            break
            ;;

        *)
            echo "Invalid choice."
            ;;

    esac

done
