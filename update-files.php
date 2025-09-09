<?php
// Простой скрипт для обновления файлов на сервере
// Загрузите этот файл на сервер и запустите через браузер

echo "<h1>🚀 Обновление файлов Infin8ty</h1>";

// Список файлов для обновления
$files = [
    'index.html',
    'debit-card.html', 
    'offshore-banking.html',
    'wallet.html',
    'transact.html',
    'pricing.html',
    'contact-us.html',
    'log-in.html',
    'sign-up.html',
    'forgot-password.html',
    'reset-password.html',
    'legal.html',
    'styles.css',
    'script.js',
    'logo.png',
    'favicon.ico'
];

$baseUrl = 'https://raw.githubusercontent.com/your-username/infin8ty-v2/main/';
$localPath = '/var/www/infin8ty-v2/';

echo "<h2>📁 Обновление файлов:</h2>";

foreach ($files as $file) {
    echo "<p>📄 Обновление $file...</p>";
    
    // Скачиваем файл с GitHub
    $content = file_get_contents($baseUrl . $file);
    
    if ($content !== false) {
        // Сохраняем файл
        $result = file_put_contents($localPath . $file, $content);
        
        if ($result !== false) {
            echo "<span style='color: green;'>✅ $file обновлен (" . strlen($content) . " байт)</span><br>";
        } else {
            echo "<span style='color: red;'>❌ Ошибка сохранения $file</span><br>";
        }
    } else {
        echo "<span style='color: red;'>❌ Ошибка загрузки $file</span><br>";
    }
}

echo "<h2>🔄 Перезагрузка Nginx:</h2>";
$nginxReload = shell_exec('systemctl reload nginx 2>&1');
echo "<pre>$nginxReload</pre>";

echo "<h2>✅ Обновление завершено!</h2>";
echo "<p><a href='/'>Перейти на сайт</a></p>";
?>
