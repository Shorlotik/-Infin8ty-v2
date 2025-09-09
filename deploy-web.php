<?php
// deploy-web.php - Веб-интерфейс для обновления файлов
// Разместить на сервере для ручного обновления

$upload_dir = '/var/www/infin8ty-v2/';
$allowed_files = [
    'index.html', 'debit-card.html', 'offshore-banking.html', 'wallet.html',
    'transact.html', 'pricing.html', 'contact-us.html', 'log-in.html',
    'sign-up.html', 'forgot-password.html', 'reset-password.html', 'legal.html',
    'styles.css', 'script.js', 'logo.png', 'favicon.ico'
];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['files'])) {
    $results = [];
    
    foreach ($_FILES['files']['name'] as $key => $filename) {
        if (in_array($filename, $allowed_files)) {
            $tmp_name = $_FILES['files']['tmp_name'][$key];
            $target_path = $upload_dir . $filename;
            
            if (move_uploaded_file($tmp_name, $target_path)) {
                chmod($target_path, 0644);
                $results[] = "✅ $filename uploaded successfully";
            } else {
                $results[] = "❌ Failed to upload $filename";
            }
        } else {
            $results[] = "⚠️ $filename not allowed";
        }
    }
    
    // Reload nginx
    exec('systemctl reload nginx 2>/dev/null || service nginx reload 2>/dev/null || /etc/init.d/nginx reload 2>/dev/null');
    
    echo json_encode(['status' => 'success', 'results' => $results]);
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Infin8ty Deploy</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #333; text-align: center; }
        .upload-area { border: 2px dashed #ddd; padding: 40px; text-align: center; margin: 20px 0; border-radius: 8px; }
        .upload-area:hover { border-color: #6366f1; }
        input[type="file"] { margin: 20px 0; }
        button { background: #6366f1; color: white; padding: 12px 24px; border: none; border-radius: 6px; cursor: pointer; font-size: 16px; }
        button:hover { background: #5b5bd6; }
        .results { margin-top: 20px; padding: 15px; background: #f8f9fa; border-radius: 6px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 Infin8ty Deploy</h1>
        <p>Upload files to update the website:</p>
        
        <form id="uploadForm" enctype="multipart/form-data">
            <div class="upload-area">
                <p>📁 Select files to upload</p>
                <input type="file" name="files[]" multiple accept=".html,.css,.js,.png,.ico">
            </div>
            <button type="submit">Upload & Deploy</button>
        </form>
        
        <div id="results" class="results" style="display: none;"></div>
    </div>

    <script>
        document.getElementById('uploadForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const resultsDiv = document.getElementById('results');
            
            fetch('', {
                method: 'POST',
                body: formData
            })
            .then(response => response.json())
            .then(data => {
                resultsDiv.innerHTML = data.results.join('<br>');
                resultsDiv.style.display = 'block';
            })
            .catch(error => {
                resultsDiv.innerHTML = '❌ Error: ' + error.message;
                resultsDiv.style.display = 'block';
            });
        });
    </script>
</body>
</html>
