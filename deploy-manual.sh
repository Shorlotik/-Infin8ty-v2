#!/bin/bash

# deploy-manual.sh - Ручное обновление файлов
# Копирует файлы в указанную директорию

echo "🚀 Infin8ty Manual Deploy Script"
echo "================================="

# Директория назначения (замените на вашу)
TARGET_DIR="/tmp/infin8ty-deploy/"

echo "📁 Creating target directory: $TARGET_DIR"
mkdir -p "$TARGET_DIR"

# Файлы для копирования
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

echo "📄 Copying files..."

for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        cp "$file" "$TARGET_DIR"
        echo "  ✅ Copied $file"
    else
        echo "  ⚠️ File $file not found"
    fi
done

echo ""
echo "📋 Manual deployment instructions:"
echo "1. Copy files from $TARGET_DIR to your server"
echo "2. Upload to: /var/www/infin8ty-v2/"
echo "3. Set permissions: chmod 644 *.html *.css *.js *.png *.ico"
echo "4. Reload nginx: systemctl reload nginx"
echo ""
echo "🌐 Site: https://infin8ty-v2.dev.progmateq.com"
echo "📁 Files ready in: $TARGET_DIR"
