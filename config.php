<?php
// Update these settings to match your local MySQL/XAMPP configuration.
define('DB_HOST', '127.0.0.1');
define('DB_NAME', 'car_rental');
define('DB_USER', 'root');
define('DB_PASS', '');
session_start();
try {
    $pdo = new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4', DB_USER, DB_PASS, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    exit('Database connection failed. Check config.php and import DDL.sql.');
}
function e($value): string { return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); }
function customer_logged_in(): bool { return isset($_SESSION['customer_id']); }
function admin_logged_in(): bool { return isset($_SESSION['admin_id']); }
function require_customer(): void { if (!customer_logged_in()) { header('Location: login.php'); exit; } }
function require_admin(): void { if (!admin_logged_in()) { header('Location: ../admin_login.php'); exit; } }
function flash(string $message, string $type='success'): void { $_SESSION['flash'] = [$message, $type]; }
function redirect(string $url): never { header('Location: '.$url); exit; }
function csrf_token(): string { if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function verify_csrf(): void { if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) { http_response_code(419); exit('Invalid request token. Refresh and try again.'); } }
?>
