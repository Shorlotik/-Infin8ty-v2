#!/bin/bash

# deploy-curl.sh - Обновление файлов через HTTP POST
# Использует веб-интерфейс deploy-web.php

echo "🚀 Infin8ty Curl Deploy Script"
echo "==============================="

# URL веб-интерфейса (замените на ваш)
DEPLOY_URL="https://infin8ty-v2.dev.progmateq.com/deploy-web.php"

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

echo "📁 Uploading files via HTTP POST..."

# Создаем команду curl с файлами
CURL_CMD="curl -X POST"

for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        CURL_CMD="$CURL_CMD -F \"files[]=@$file\""
        echo "  📄 Adding $file..."
    else
        echo "  ⚠️ File $file not found"
    fi
done

CURL_CMD="$CURL_CMD \"$DEPLOY_URL\""

echo "🔄 Executing upload..."
eval $CURL_CMD

echo "✅ HTTP upload completed!"
echo "🌐 Site: https://infin8ty-v2.dev.progmateq.com"
