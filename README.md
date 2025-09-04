# Infin8ty v2 Website

Современный сайт для бренда Infin8ty с доменом `infin8ty-v2.dev.progmateq.com`

## 🚀 Быстрый старт

### Локальный запуск
```bash
# Открыть index.html в браузере
open index.html
```

### Docker запуск
```bash
# Собрать и запустить
docker-compose up -d

# С SSL (автоматически)
docker-compose --profile ssl up -d
```

## 🌐 Домен и настройка

### DNS настройки
```
Type: A
Name: infin8ty-v2
Value: [IP вашего сервера]
TTL: 300
```

### SSL сертификат
```bash
# Let's Encrypt
sudo certbot certonly --standalone -d infin8ty-v2.dev.progmateq.com
```

## 📁 Структура проекта

```
shablonSite/
├── index.html          # Главная страница
├── legal.html          # Юридические документы
├── styles.css          # Стили
├── script.js           # JavaScript
├── config.js           # Конфигурация
├── logo.png            # Логотип
├── deploy.sh           # Скрипт развертывания
├── Dockerfile          # Docker образ
├── docker-compose.yml  # Docker Compose
└── domain-setup.md     # Инструкции по домену
```

## 🚀 Развертывание

### Автоматическое развертывание
```bash
# Сделать исполняемым
chmod +x deploy.sh

# Запустить развертывание
sudo ./deploy.sh
```

### Ручное развертывание
```bash
# Создать директорию
sudo mkdir -p /var/www/infin8ty-v2

# Скопировать файлы
sudo cp *.html *.css *.js *.png /var/www/infin8ty-v2/

# Установить права
sudo chown -R www-data:www-data /var/www/infin8ty-v2
sudo chmod -R 755 /var/www/infin8ty-v2
```

## ⚙️ Конфигурация

### Переменные окружения
Файл `config.js` содержит все настройки:

```javascript
window.SITE_CONFIG = {
    domain: 'infin8ty-v2.dev.progmateq.com',
    siteUrl: 'https://infin8ty-v2.dev.progmateq.com',
    // ... другие настройки
};
```

### Nginx конфигурация
См. `domain-setup.md` для полной настройки Nginx.

## 🔧 Разработка

### Добавление новых страниц
1. Создать HTML файл
2. Добавить в навигацию
3. Обновить `deploy.sh`

### Изменение стилей
1. Отредактировать `styles.css`
2. Проверить в браузере
3. Запустить `deploy.sh`

## 📱 Особенности

- ✅ **Адаптивный дизайн** - работает на всех устройствах
- ✅ **SEO оптимизация** - мета-теги, Open Graph
- ✅ **Современный UI** - градиенты, анимации, тени
- ✅ **Брендинг Infin8ty** - везде ваш бренд
- ✅ **Legal документы** - Terms, Privacy, Cookie Policy
- ❌ **Без Blog** - как требовалось

## 🌍 Домен

**Основной домен:** `infin8ty-v2.dev.progmateq.com`

### Проверка
```bash
# DNS
nslookup infin8ty-v2.dev.progmateq.com

# SSL
curl -I https://infin8ty-v2.dev.progmateq.com

# Сайт
open https://infin8ty-v2.dev.progmateq.com
```

## 🚨 Устранение неполадок

### Сайт не загружается
1. Проверить DNS настройки
2. Проверить Nginx статус: `sudo systemctl status nginx`
3. Проверить логи: `sudo tail -f /var/log/nginx/error.log`

### SSL ошибки
1. Проверить сертификат: `sudo certbot certificates`
2. Обновить сертификат: `sudo certbot renew`
3. Перезагрузить Nginx: `sudo systemctl reload nginx`

### Docker проблемы
```bash
# Пересобрать образ
docker-compose down
docker-compose build --no-cache
docker-compose up -d

# Проверить логи
docker-compose logs infin8ty-v2
```

## 📞 Поддержка

- **Email:** hello@infin8ty.com
- **Документация:** см. `domain-setup.md`
- **Логи:** `/var/log/nginx/`

## 📄 Лицензия

© 2024 Infin8ty. Все права защищены.
