#!/bin/bash

# Функция для исправления футера
fix_footer() {
    local file=$1
    echo "Исправляем $file..."
    
    # Заменяем старый футер на новый
    sed -i '' 's|<div class="footer-logo">|<div class="footer-left">|g' "$file"
    sed -i '' 's|<p>Copyright © 2024 | Infin8ty.io | All Rights Reserved</p>|<span class="logo-text">Infin8ty</span>|g' "$file"
    sed -i '' 's|<div class="footer-links">|<div class="footer-right">|g' "$file"
    
    # Добавляем социальные ссылки после логотипа
    sed -i '' 's|</div>|</div>|g' "$file"
    
    echo "Готово: $file"
}

# Исправляем оставшиеся страницы
fix_footer "pricing.html"
fix_footer "transact.html" 
fix_footer "wallet.html"

echo "Все страницы исправлены!"
