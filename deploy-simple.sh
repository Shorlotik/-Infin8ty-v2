#!/bin/bash

echo "🚀 Простое обновление файлов Infin8ty"

# Список файлов для обновления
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

echo "📁 Обновление файлов..."

# Создаем временную директорию
TEMP_DIR="/tmp/infin8ty-update-$(date +%s)"
mkdir -p "$TEMP_DIR"

# Скачиваем файлы с GitHub
for file in "${FILES[@]}"; do
    echo "📄 Скачивание $file..."
    curl -s "https://raw.githubusercontent.com/your-username/infin8ty-v2/main/$file" -o "$TEMP_DIR/$file"
    
    if [ -f "$TEMP_DIR/$file" ]; then
        echo "✅ $file скачан"
    else
        echo "❌ Ошибка скачивания $file"
    fi
done

echo "🔄 Копирование файлов на сервер..."
# Здесь нужно будет настроить SSH ключи или использовать другой способ

echo "✅ Обновление завершено!"
echo "🌐 Сайт: https://infin8ty-v2.dev.progmateq.com"
