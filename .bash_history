apt update && apt upgrade -y
apt install apache2 -y
systemctl enable apache2
systemctl start apache2
curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -
apt install -y nodejs
node -v
npm -v
npm install -g pm2
cd /var/www/html
unzip code.zip
apt install unzip
unzip code.zip
npm install
npm run build
apt update
apt install software-properties-common -y
add-apt-repository ppa:ondrej/php -y
apt update
apt install php8.3 php8.3-cli php8.3-common php8.3-mysql php8.3-xml php8.3-mbstring php8.3-curl php8.3-zip php8.3-bcmath php8.3-gd unzip curl -y
php -v
apt install mysql-server -y
systemctl enable mysql
systemctl start mysql
mysql_secure_installation
mysql -u root -p
cd ~
curl -sS https://getcomposer.org/installer | php
mv composer.phar /usr/local/bin/composer
composer -V
cd /var/www/admin
unzip code.zip
composer install
php artisan key:generate
chown -R www-data:www-data /var/www/admin
chmod -R 775 /var/www/admin/storage
chmod -R 775 /var/www/admin/bootstrap/cache
nano /etc/apache2/sites-available/admin.revival-talk.com.conf
a2enmod rewrite
a2ensite admin.revival-talk.com.conf
systemctl reload apache2
certbot --apache -d admin.revival-talk.com
tail -f /var/www/laravel-admin/storage/logs/laravel.log
tail -f /var/www/admin/storage/logs/laravel.log
tail -f /var/log/apache2/error.log
tail -n 50 /var/www/admin/storage/logs/laravel.log
ls
tail -n 50 /var/log/apache2/laravel-error.log
a2enmod headers
systemctl restart apache2
a2enmod rewrite
a2enmod proxy
a2enmod proxy_http
systemctl restart apache2
apt update
apt install certbot python3-certbot-apache -y
certbot --apache -d admin.revival-talk.com
cd ..
cd html
ls
npm run build
certbot --apache -d revival-talk.com
npm run build
a2enmod proxy
a2enmod proxy_http
a2enmod rewrite
a2enmod headers
nano /etc/apache2/sites-available/nextjs.conf
a2ensite nextjs.conf
a2dissite 000-default.conf
systemctl restart apache2
certbot --apache -d revival-talk.com
npm run build
cd /var/www/html
rm -rf .next node_modules public scripts src
unzip code.zip
npm install
npm run build
a2ensite nextjs.conf
a2dissite 000-default.conf
systemctl restart apache2
pm2 start npm --name "revival-talk" -- start
pm2 save
pm2 startup
pm2 list
pm2 logs revival-talk --lines 100
rm -rf /var/www/html/*
cp -r out/* /var/www/html/
ls
unzip code.zip
npm install
npm run build
pm2 restart revival-talk
pm2 list
pm2 logs
nano /var/www/html/next.config.js
rm -rf .next node_modules 
rm -rf out
npm install
npm run build
pm2 delete revival-talk
pm2 start npm --name "revival-talk" -- start
pm2 save
pm2 list
curl http://localhost:3000
pm2 show revival-talk
ss -tlnp | grep node
netstat -tlnp | grep node
pm2 delete revival-talk
PORT=3000 pm2 start npm --name "revival-talk" -- start
pm2 save
pm2 list
pm2 logs
ss -tlnp | grep 8004
ss -tlnp | grep 3000
nano /etc/apache2/sites-enabled/revival-talk.conf
nano /etc/apache2/sites-enabled/revival-talk-le-ssl.conf
systemctl restart apache2
pm2 restart revival-talk
nano /etc/apache2/sites-available/revival-talk.conf
nano /etc/apache2/sites-available/admin.revival-talk.conf
a2ensite revival-talk.conf
a2ensite admin.revival-talk.conf
a2enmod rewrite
a2enmod proxy
a2enmod proxy_http
systemctl restart apache2
ls /etc/apache2/sites-enabled/
systemctl restart apache2
pm2 restart revival-talk
a2dissite admin.revival-talk.conf
rm /etc/apache2/sites-available/admin.revival-talk.conf
ls /etc/apache2/sites-available/
a2dissite 000-default.conf
a2dissite nextjs.conf
a2dissite nextjs-le-ssl.conf
ls /etc/apache2/sites-available/
a2dissite nextjs.conf
a2dissite nextjs-le-ssl.conf
rm /etc/apache2/sites-available/nextjs.conf
rm /etc/apache2/sites-available/nextjs-le-ssl.conf
a2dissite 000-default.conf
a2dissite default-ssl.conf
ls /etc/apache2/sites-available/
a2dissite default-ssl.conf
nano /etc/apache2/sites-available/revival-talk.conf
nano /etc/apache2/sites-available/revival-talk-le-ssl.conf
nano /etc/apache2/sites-available/admin.revival-talk.com-le-ssl.conf
systemctl restart apache2
systemctl status apache2.service --no-pager -l
apache2ctl configtest
ss -tlnp | grep :80
ss -tlnp | grep :443
pkill -f apache
pkill -f httpd
systemctl stop apache2
apachectl -k start
apache2ctl -M | grep -E "proxy|ssl"
a2enmod proxy
a2enmod proxy_http
a2enmod ssl
systemctl restart apache2
ss -tlnp | grep -E ':80|:443'
journalctl -xeu apache2.service --no-pager | tail -n 80
a2dissite admin.revival-talk.com-le-ssl.conf
a2dissite revival-talk-le-ssl.conf
systemctl restart apache2
rm -f /etc/apache2/sites-enabled/revival-talk-le-ssl.conf
rm -f /etc/apache2/sites-enabled/admin.revival-talk.com-le-ssl.conf
a2ensite revival-talk-le-ssl.conf
a2ensite admin.revival-talk.com-le-ssl.conf
ls -l /etc/apache2/sites-enabled/
rm -f /etc/apache2/sites-enabled/revival-talk.conf
a2ensite revival-talk.conf
systemctl restart apache2
systemctl status apache2 --no-pager
journalctl -xeu apache2.service --no-pager | tail -n 120
apachectl -X
apache2ctl -S
nano /etc/apache2/sites-available/000-default.conf
nano /etc/apache2/sites-available/default-ssl.conf
grep -R "DocumentRoot /var/www/html" /etc/apache2/sites-enabled/
systemctl restart apache2
journalctl -xeu apache2.service --no-pager | tail -n 200
apachectl -e debug
ss -tlnp | grep -E ':80|:443'
a2dissite admin.revival-talk.com-le-ssl.conf
a2dissite revival-talk-le-ssl.conf
a2dissite nextjs-le-ssl.conf
systemctl restart apache2
systemctl reload apache2
systemctl status apache2 --no-pager -l
pm2 list
pm2 logs revival-talk --lines 50
nano /var/www/html/server.js
nano /etc/apache2/sites-available/revival-talk.conf
nano /etc/apache2/sites-available/revival-talk-le-ssl.conf
pm2 restart revival-talk
systemctl restart apache2
a2enmod proxy proxy_http proxy_ssl
systemctl restart apache2
a2enmod proxy proxy_http ssl
systemctl restart apache2
curl http://127.0.0.1:8004
curl -I http://revival-talk.com
a2ensite revival-talk-le-ssl.conf
systemctl reload apache2
nano /etc/apache2/sites-available/revival-talk-le-ssl.conf
a2enmod ssl proxy proxy_http headers rewrite
systemctl restart apache2
ufw allow 80
ufw allow 443
ufw reload
curl -I https://revival-talk.com
nano /etc/apache2/sites-available/revival-talk-le-ssl.conf
systemctl reload apache2
pm2 logs revival-talk --lines 100
nano /etc/apache2/sites-available/revival-talk-le-ssl.conf
a2enmod proxy proxy_http rewrite headers ssl
systemctl restart apache2
pm2 restart revival-talk
systemctl reload apache2
curl -I https://revival-talk.com/_next/
a2enmod proxy
a2enmod proxy_http
a2enmod rewrite
systemctl restart apache2
nano /etc/apache2/sites-available/revival-talk.conf
a2ensite revival-talk.conf
systemctl reload apache2
certbot --apache -d revival-talk.com
curl -I https://revival-talk.com
rm -rf .next
npm install
npm run build
pm2 delete revival-talk
pm2 start server.js --name revival-talk
pm2 save
pm2 list
curl http://127.0.0.1:8004
NODE_ENV=production NODE_PORT=8004 pm2 start server.js --name revival-talk
pm2 delete revival-talk
NODE_ENV=production NODE_PORT=8004 pm2 start server.js --name revival-talk
pm2 save
ss -tulnp | grep 8004
curl http://127.0.0.1:8004
pm2 delete revival-talk
pm2 kill
NODE_ENV=production NODE_PORT=8004 pm2 start server.js --name revival-talk
ss -tulnp | grep 8004
curl http://127.0.0.1:8004
pm2 delete revival-talk
pm2 start server.js --name revival-talk
pm2 save
ss -tulnp | grep 8004
curl http://127.0.0.1:8004
systemctl restart apache2
ss -tulnp | grep node
pm2 logs revival-talk --lines 20
rm -rf .next node_modules
npm install
npm run build
pm2 delete revival-talk
pm2 start server.js --name revival-talk
pm2 save
ss -tulnp | grep 8004
curl http://127.0.0.1:8004
ping admin.revival-talk.com
cd ..
cd admin
nano /etc/apache2/sites-available/admin.revival-talk.com.conf
nano /etc/apache2/sites-available/admin.revival-talk.com-le-ssl.conf
a2ensite admin.revival-talk.com.conf
a2ensite admin.revival-talk.com-le-ssl.conf
systemctl reload apache2
apache2ctl -S
ls -la /var/www/admin
chown -R www-data:www-data /var/www/admin
chmod -R 755 /var/www/admin
ufw status
ufw allow 80
ufw allow 443
ufw reload
systemctl restart apache2
cd /var/www/admin
php artisan config:clear
php artisan cache:clear
php artisan route:clear
systemctl restart apache2
curl -I https://admin.revival-talk.com/api/get_settings
sudo systemctl restart apache2
curl -I https://admin.revival-talk.com/api/get_settings
ls /var/www/
cd /var/www/admin/
ls
ls -a
nano .env
git status
nano .gitignore 
git init
git status
git remote add origin https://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@github.com/eugene-ilunga/revival-talk.git
git branch -M main
git status
ls /pu
ls public/
git commit -m "first commit"
git status
git add .
git commit -m "first commit"
git push -u origin main
clear
cd /var/www/html
pm2 list
pm2 logs
pm2 stop revival-talk
npm run build
pm2 start revival-talk
pm2 stop revival-talk
pm2 delete revival-talk
rm -rf .next node_modules
npm install
npm run build
pm2 start npm --name revival-talk -- start
cd /var/www/
ls
cd admin
ls -a
nano .env
php artisan config:clear
ls -a
cd resources/
ls
cd ..
cd storage/
ls
cd logs
ls
nano laravel.log 
ls
cd /var/
ls
cd www/
ls
ls -a
cd html/
ls -a
nano .env 
cd /var/www/
ls
cd html/
ls -a
nano .env 
systemctl restart nginx
cd /var/www/
ls
ps aux | grep -E "apache|nginx"
systemctl restart apache2
ls
cd html/
ls -a
nano .env 
cd .next/
ls
cd ..
ls
mkdir -p backup_builds
ls
mv .next backup_builds/next_old_$(date +%F_%H-%M)
ls -a
cd backup_builds/
lls -a
ls -a
cd ..
npm run build
mv backup_builds/next_old_* .next
ls
ls backup_builds/
cd backup_builds/
ls -a
ls
cd ..
ls -a
cd /var/www/
ls -a
cd html/
ls -a
rm -rf node_modules
npm install
pm2 logs
cd var
cd /var
cd www/html
pm2 list
pm2 stop revival-talk
rm -rf .next node_modules
npm install
npm run build
pm2 start revival-talk
cd/var/www/html
cd var/www
cd /var
cd /www
ls
cd www
cd html
pm2 list
pm2 stop revival-talk
rm -rf .next node_modules
npm install
npm run build
pm2 start revival-talk
