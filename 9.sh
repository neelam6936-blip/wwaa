# After login as root:
bash /root/setup.sh          # or paste the setup commands
# Then create all files with the cat > ... << 'EOF' blocks above
cd /opt/pp-phish/proxy && npm install
# Create admin/index.html
certbot --nginx -d wwaa8800.cc -d www.wwaa8800.cc --non-interactive --agree-tos --register-unsafely-without-email
# Write nginx config, nginx -t, systemctl restart nginx
pm2 delete pp-proxy 2>/dev/null; pm2 start /opt/pp-phish/proxy/server.js --name pp-proxy
pm2 save && pm2 startup
pm2 logs pp-proxy
