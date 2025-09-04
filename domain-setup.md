# Настройка домена infin8ty-v2.dev.progmateq.com

## 1. DNS Настройки

### A Record
```
Type: A
Name: infin8ty-v2
Value: [IP-адрес вашего сервера]
TTL: 300
```

### CNAME Record (если используете CDN)
```
Type: CNAME
Name: infin8ty-v2
Value: [ваш-домен.cdn.com]
TTL: 300
```

## 2. SSL Сертификат

### Let's Encrypt (бесплатно)
```bash
# Установка Certbot
sudo apt-get update
sudo apt-get install certbot

# Получение сертификата
sudo certbot certonly --standalone -d infin8ty-v2.dev.progmateq.com

# Автообновление
sudo crontab -e
# Добавить строку:
0 12 * * * /usr/bin/certbot renew --quiet
```

### Cloudflare (рекомендуется)
1. Добавить домен в Cloudflare
2. Настроить DNS записи
3. Включить SSL/TLS: Full (strict)

## 3. Nginx Конфигурация

Создать файл `/etc/nginx/sites-available/infin8ty-v2`:

```nginx
server {
    listen 80;
    server_name infin8ty-v2.dev.progmateq.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name infin8ty-v2.dev.progmateq.com;
    
    # SSL Configuration
    ssl_certificate /etc/letsencrypt/live/infin8ty-v2.dev.progmateq.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/infin8ty-v2.dev.progmateq.com/privkey.pem;
    
    # Security Headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header Referrer-Policy "no-referrer-when-downgrade" always;
    add_header Content-Security-Policy "default-src 'self' http: https: data: blob: 'unsafe-inline'" always;
    
    # Root directory
    root /var/www/infin8ty-v2;
    index index.html;
    
    # Gzip compression
    gzip on;
    gzip_vary on;
    gzip_min_length 1024;
    gzip_proxied expired no-cache no-store private must-revalidate auth;
    gzip_types text/plain text/css text/xml text/javascript application/x-javascript application/xml+rss;
    
    # Cache static files
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
    
    # Main location
    location / {
        try_files $uri $uri/ /index.html;
    }
    
    # API endpoints (если нужны)
    location /api/ {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

## 4. Активация сайта

```bash
# Создать символическую ссылку
sudo ln -s /etc/nginx/sites-available/infin8ty-v2 /etc/nginx/sites-enabled/

# Проверить конфигурацию
sudo nginx -t

# Перезагрузить Nginx
sudo systemctl reload nginx
```

## 5. Развертывание файлов

```bash
# Создать директорию
sudo mkdir -p /var/www/infin8ty-v2

# Скопировать файлы
sudo cp index.html /var/www/infin8ty-v2/
sudo cp legal.html /var/www/infin8ty-v2/
sudo cp styles.css /var/www/infin8ty-v2/
sudo cp script.js /var/www/infin8ty-v2/
sudo cp config.js /var/www/infin8ty-v2/
sudo cp logo.png /var/www/infin8ty-v2/

# Установить права
sudo chown -R www-data:www-data /var/www/infin8ty-v2
sudo chmod -R 755 /var/www/infin8ty-v2
```

## 6. Проверка

После настройки проверьте:

1. **DNS**: `nslookup infin8ty-v2.dev.progmateq.com`
2. **SSL**: https://www.ssllabs.com/ssltest/
3. **Сайт**: https://infin8ty-v2.dev.progmateq.com

## 7. Мониторинг

### Логи Nginx
```bash
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

### Статус сервисов
```bash
sudo systemctl status nginx
sudo systemctl status certbot.timer
```

## 8. Автоматическое развертывание

Создать скрипт `deploy.sh`:

```bash
#!/bin/bash
echo "🚀 Deploying Infin8ty v2..."

# Backup current version
sudo cp -r /var/www/infin8ty-v2 /var/www/infin8ty-v2.backup.$(date +%Y%m%d_%H%M%S)

# Copy new files
sudo cp *.html *.css *.js *.png /var/www/infin8ty-v2/

# Set permissions
sudo chown -R www-data:www-data /var/www/infin8ty-v2
sudo chmod -R 755 /var/www/infin8ty-v2

# Reload nginx
sudo systemctl reload nginx

echo "✅ Deployment completed!"
echo "🌐 Site: https://infin8ty-v2.dev.progmateq.com"
```

Сделать исполняемым: `chmod +x deploy.sh`
