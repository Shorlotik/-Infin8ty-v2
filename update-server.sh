#!/bin/bash

echo "🚀 Updating Infin8ty website files on server..."

# Server details
SERVER_IP="178.124.162.150"
SERVER_USER="root"  # Adjust if needed
SERVER_PATH="/var/www/infin8ty-v2"  # Adjust if needed

# Files to update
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

echo "📁 Copying files to server..."

# Copy each file
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "  📄 Copying $file..."
        scp "$file" "$SERVER_USER@$SERVER_IP:$SERVER_PATH/"
    else
        echo "  ❌ File $file not found locally"
    fi
done

echo "🔄 Reloading Nginx..."
ssh "$SERVER_USER@$SERVER_IP" "systemctl reload nginx"

echo "✅ Update completed!"
echo "🌐 Site: https://infin8ty-v2.dev.progmateq.com"
