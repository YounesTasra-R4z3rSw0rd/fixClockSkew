#!/bin/bash

# Check if domain name argument is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <domain_name>"
  exit 1
fi

DOMAIN="$1"

echo "[*] Disabling NTP synchronization..."
sudo timedatectl set-ntp off

echo "[*] Syncing time from $DOMAIN..."
sudo rdate -n "$DOMAIN"

if [ $? -eq 0 ]; then
  echo "[+] Time successfully synchronized with $DOMAIN"
else
  echo "[!] Failed to synchronize time with $DOMAIN"
  exit 2
fi
