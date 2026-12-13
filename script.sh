#!/bin/bash
#
# Detta skript samlar in grundläggande systeminformation (RECON).
# This script collects basic system information (RECON).
#
# Användningsområden: systemadministration, felsökning och säkerhetsanalys.
# Use cases: system administration, troubleshooting and security analysis.
#
# Originalmall / Original template: Frans Schartau
# Last Update: 2026-12-13

# Färgkoder / Colour codes
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
XX='\033[0m'

# Rensa skärmen och visa banner / Clear screen and display banner
clear
echo -e "${YELLOW}****************************************************************"
echo "  RECON – Linux System Information"
echo "  Insamling av systeminformation / System information gathering"
echo "  Körs av / Executed by: $USER"
echo "  Datum / Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo -e "****************************************************************${XX}"

# 1. SYSTEMINFORMATION / SYSTEM INFORMATION
echo -e "\n${GREEN}[+] 1. SYSTEMINFORMATION / SYSTEM INFORMATION${XX}"

echo "Operativsystem och kernel / Operating system and kernel:"
uname -a
echo

echo "Datornamn / Hostname:"
hostname
echo

echo "Drifttid och belastning / System uptime and load:"
uptime
echo

# 2. ANVÄNDARINFORMATION / USER INFORMATION
echo -e "\n${GREEN}[+] 2. ANVÄNDARINFORMATION / USER INFORMATION${XX}"

echo "Aktuell användare / Current user:"
whoami
echo

echo "Användar-ID och grupper / User ID and group memberships:"
id
echo

# 3. HÅRDVARA OCH LAGRING / HARDWARE AND STORAGE
echo -e "\n${GREEN}[+] 3. HÅRDVARA OCH LAGRING / HARDWARE AND STORAGE${XX}"

echo "Processor / Processor:"
lscpu | grep "Model name" | sed 's/Model name:\s*/CPU: /'
echo

echo "Minnesanvändning / Memory usage:"
free -h | awk '/^Mem:/ {print "RAM: " $3 " / " $2 " (använt / used)"}'
echo

echo "Diskutrymme för rotfilsystemet / Root filesystem disk usage:"
df -h /
echo

# 4. PROCESSER OCH PROGRAMVARA / PROCESSES AND SOFTWARE
echo -e "\n${GREEN}[+] 4. PROCESSER OCH PROGRAMVARA / PROCESSES AND SOFTWARE${XX}"

echo "SSH-relaterade processer / SSH-related processes:"
ps aux | grep '[s]sh'
echo

echo "Installerad Sudo-version / Installed Sudo version:"
sudo -V
echo

# 5. NÄTVERKSINFORMATION / NETWORK INFORMATION
echo -e "\n${GREEN}[+] 5. NÄTVERKSINFORMATION / NETWORK INFORMATION${XX}"

echo "Nätverksgränssnitt / Network interfaces:"
ifconfig -a
echo

echo "Routingtabell / Routing table:"
ip route
echo

echo "Lyssnande TCP- och UDP-portar / Listening TCP and UDP ports:"
ss -tuln
echo

# 6. SÄKERHETSKONTROLLER / SECURITY CHECKS (LinPEAS)
# Source: https://github.com/peass-ng/PEASS-ng
# Release: 20261207-948540be

echo -e "\n${GREEN}[+] 6. SÄKERHETSKONTROLLER / SECURITY CHECKS (LinPEAS)${XX}"

# Check 1: IP forwarding
# Adapted from linpeas.sh, lines 15626-15629
# Original command: sysctl "$sysctl_var"

echo "IP-vidarebefordran / IP forwarding:"
echo "0 = Inaktiverad / Disabled, 1 = Aktiverad / Enabled"
sysctl net.ipv4.ip_forward net.ipv6.conf.all.forwarding
echo

# Check 2: NetworkManager file permissions
# Adapted from linpeas.sh, lines 21024-21025
# Original commands: ls -ld "$f" and ls -ld "$ff"

echo "Nätverksprofilernas filbehörigheter / Network profile permissions:"
ls -ld /etc/NetworkManager/system-connections
ls -ld /etc/NetworkManager/system-connections/*.nmconnection
echo

# Avslutning / Completion
echo -e "${YELLOW}****************************************************************"
echo "  Insamling av systeminformation slutförd."
echo "  System information gathering completed."
echo -e "****************************************************************${XX}"
