#!/bin/bash

echo "=============================="
echo "   SYSTEM AUDIT REPORT"
echo "=============================="
echo ""

# OS Information
echo "[+] OS Information"
uname -a
echo ""

# OS Release (more readable)
if [ -f /etc/os-release ]; then
    cat /etc/os-release | grep PRETTY_NAME
fi
echo ""

# Current User
echo "[+] Current User"
whoami
echo ""

# Logged-in Users
echo "[+] Logged-in Users"
who
echo ""

# All System Users (local accounts)
echo "[+] System Users (UID >= 1000)"
awk -F: '$3 >= 1000 {print $1}' /etc/passwd
echo ""

# Open Ports
echo "[+] Open Ports (Listening)"
ss -tuln
echo ""

# Highlight Common Risky Ports
echo "[+] Common Risky Ports (22, 80, 443, 3389)"
ss -tuln | grep -E ':(22|80|443|3389)'
echo ""

# Sudo Users
echo "[+] Sudo Group Members"
getent group sudo
echo ""

# Running Services (systemd)
echo "[+] Running Services"
systemctl list-units --type=service --state=running | head -n 15
echo "..."
echo ""

# Disk Usage
echo "[+] Disk Usage"
df -h
echo ""

# Memory Usage
echo "[+] Memory Usage"
free -h
echo ""

echo "=============================="
echo "   END OF REPORT"
echo "=============================="
