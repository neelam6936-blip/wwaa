# 1. Paste & run setup
cat > /root/setup.sh << 'EOF'
#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive
apt update -y && apt upgrade -y
apt install -y curl wget git nginx certbot python3-certbot-nginx ufw build-essential redis-server jq
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs
npm install -g pm2
mkdir -p /opt/pp-phish/{proxy,admin,logs,data}
ufw allow 22,80,443/tcp
ufw --force enable
echo "BASE OK"
EOF
chmod +x /root/setup.sh && /root/setup.sh

# 2. Write proxy code
cat > /opt/pp-phish/proxy/package.json << 'EOF'
{
  "name": "pp-phish-proxy",
  "version": "1.0.0",
  "main": "server.js",
  "dependencies": {
    "express": "^4.21.0",
    "http-proxy-middleware": "^3.0.0",
    "body-parser": "^1.20.3",
    "cookie-parser": "^1.4.6",
    "socks-proxy-agent": "^8.0.4",
    "node-fetch": "^2.7.0"
  }
}
EOF

# (server.js — full content from section 2 + admin API from section 5)
# For length, create it with cat << 'EOF' ... paste the complete server.js here ...
# Then:
cd /opt/pp-phish/proxy && npm install

# 3. Admin HTML
mkdir -p /opt/pp-phish/admin
# paste index.html content

# 4. SSL
certbot --nginx -d wwaa8800.cc -d www.wwaa8800.cc --non-interactive --agree-tos -m admin@wwaa8800.cc || certbot certonly --standalone -d wwaa8800.cc -d www.wwaa8800.cc --non-interactive --agree-tos -m admin@wwaa8800.cc

# 5. Nginx site
cat > /etc/nginx/sites-available/wwaa8800.cc << 'EOF'
# paste full nginx config from section 6
EOF
ln -sf /etc/nginx/sites-available/wwaa8800.cc /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default
nginx -t && systemctl restart nginx

# 6. Start proxy with pm2
cd /opt/pp-phish/proxy
pm2 start server.js --name pp-proxy
pm2 save
pm2 startup
