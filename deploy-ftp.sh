#!/bin/bash

# deploy-ftp.sh - FTP/SFTP скрипт для обновления файлов
# Использовать если SSH недоступен

echo "🚀 Infin8ty FTP Deploy Script"
echo "=============================="

# Настройки сервера (замените на ваши)
FTP_HOST="178.124.162.150"
FTP_USER="your_username"
FTP_PASS="your_password"
FTP_DIR="/var/www/infin8ty-v2/"

# Файлы для загрузки
FILES=(
    "index.html"
    "debit-card.html" 
    "offshore-banking.html"
    "wallet.html"
    "transact.html"
    "pricing.html"
    "contact-us.html"
    "log-in.html"
    "sign-up.html"
    "forgot-password.html"
    "reset-password.html"
    "legal.html"
    "styles.css"
    "script.js"
    "logo.png"
    "favicon.ico"
)

echo "📁 Uploading files via FTP..."

# Создаем временный FTP скрипт
cat > ftp_script.txt << EOF
open $FTP_HOST
user $FTP_USER $FTP_PASS
binary
cd $FTP_DIR
EOF

# Добавляем команды для каждого файла
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "put $file" >> ftp_script.txt
        echo "  📄 Uploading $file..."
    else
        echo "  ⚠️ File $file not found"
    fi
done

echo "quit" >> ftp_script.txt

# Выполняем FTP загрузку
ftp -n < ftp_script.txt

# Удаляем временный файл
rm ftp_script.txt

echo "✅ FTP upload completed!"
echo "🌐 Site: https://infin8ty-v2.dev.progmateq.com"
