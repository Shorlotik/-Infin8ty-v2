#!/bin/bash

# Infin8ty v2 Deployment Script
# Для домена: infin8ty-v2.dev.progmateq.com

echo "🚀 Starting Infin8ty v2 deployment..."

# Configuration
SITE_DIR="/var/www/infin8ty-v2"
BACKUP_DIR="/var/www/backups"
DOMAIN="infin8ty-v2.dev.progmateq.com"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}❌ This script must be run as root (use sudo)${NC}"
    exit 1
fi

# Create backup directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    echo -e "${YELLOW}📁 Creating backup directory...${NC}"
    mkdir -p "$BACKUP_DIR"
fi

# Create site directory if it doesn't exist
if [ ! -d "$SITE_DIR" ]; then
    echo -e "${YELLOW}📁 Creating site directory...${NC}"
    mkdir -p "$SITE_DIR"
fi

# Backup current version if exists
if [ -d "$SITE_DIR" ] && [ "$(ls -A $SITE_DIR)" ]; then
    echo -e "${YELLOW}💾 Creating backup of current version...${NC}"
    cp -r "$SITE_DIR" "$BACKUP_DIR/infin8ty-v2.backup.$TIMESTAMP"
    echo -e "${GREEN}✅ Backup created: $BACKUP_DIR/infin8ty-v2.backup.$TIMESTAMP${NC}"
fi

# Copy new files
echo -e "${YELLOW}📋 Copying new files...${NC}"
cp *.html *.css *.js *.png *.ico "$SITE_DIR/" 2>/dev/null || {
    echo -e "${RED}❌ Failed to copy files. Make sure you're in the project directory.${NC}"
    exit 1
}

# Set proper permissions
echo -e "${YELLOW}🔐 Setting permissions...${NC}"
chown -R www-data:www-data "$SITE_DIR"
chmod -R 755 "$SITE_DIR"

# Test nginx configuration
echo -e "${YELLOW}🔍 Testing nginx configuration...${NC}"
if nginx -t > /dev/null 2>&1; then
    echo -e "${GREEN}✅ Nginx configuration is valid${NC}"
else
    echo -e "${RED}❌ Nginx configuration test failed${NC}"
    nginx -t
    exit 1
fi

# Reload nginx
echo -e "${YELLOW}🔄 Reloading nginx...${NC}"
if systemctl reload nginx > /dev/null 2>&1; then
    echo -e "${GREEN}✅ Nginx reloaded successfully${NC}"
else
    echo -e "${RED}❌ Failed to reload nginx${NC}"
    exit 1
fi

# Check if site is accessible
echo -e "${YELLOW}🌐 Checking site accessibility...${NC}"
sleep 2
if curl -s -o /dev/null -w "%{http_code}" "https://$DOMAIN" | grep -q "200\|301\|302"; then
    echo -e "${GREEN}✅ Site is accessible${NC}"
else
    echo -e "${YELLOW}⚠️  Site might not be accessible yet (DNS propagation, SSL setup, etc.)${NC}"
fi

# Cleanup old backups (keep last 5)
echo -e "${YELLOW}🧹 Cleaning up old backups...${NC}"
cd "$BACKUP_DIR"
ls -t | grep "infin8ty-v2.backup" | tail -n +6 | xargs -r rm -rf

echo -e "${GREEN}🎉 Deployment completed successfully!${NC}"
echo -e "${GREEN}🌐 Site URL: https://$DOMAIN${NC}"
echo -e "${GREEN}📁 Site directory: $SITE_DIR${NC}"
echo -e "${GREEN}💾 Latest backup: $BACKUP_DIR/infin8ty-v2.backup.$TIMESTAMP${NC}"

# Show deployment info
echo -e "\n${YELLOW}📊 Deployment Summary:${NC}"
echo -e "Files deployed: $(ls -1 $SITE_DIR | wc -l)"
echo -e "Total size: $(du -sh $SITE_DIR | cut -f1)"
echo -e "Deployment time: $(date)"
echo -e "Domain: $DOMAIN"

echo -e "\n${GREEN}✅ Ready to use!${NC}"
