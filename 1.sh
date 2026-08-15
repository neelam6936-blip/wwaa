#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive

# Update & base packages
apt update -y && apt upgrade -y
apt install -y curl wget git nginx certbot python3-certbot-nginx nodejs npm redis-server ufw build-essential python3-pip jq unzip

# Node 20 LTS
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs
npm install -g pm2

# Directories
mkdir -p /opt/pp-phish/{proxy,admin,logs,data,ssl}
cd /opt/pp-phish

# Firewall
ufw allow 22,80,443/tcp
ufw --force enable

echo "=== BASE INSTALL DONE ==="
