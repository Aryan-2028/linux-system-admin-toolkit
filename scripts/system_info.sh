#!/bin/bash

# Linux System Information Script

echo "===================================="
echo "       SYSTEM INFORMATION"
echo "===================================="

echo "Hostname:"
hostname

echo "Operating System:"
cat /etc/os-release | grep PRETTY_NAME

echo "Kernel Information:"
uname -r

echo "System Uptime:"
uptime -p

echo "Current User:"
whoami

echo "===================================="
