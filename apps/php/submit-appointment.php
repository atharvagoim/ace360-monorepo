<?php
session_start();
require __DIR__ . '/includes/data.php';

function back(string $type, string $msg, array $old = []): void
{
    $_SESSION['flash'] = ['type' => $type, 'message' => $msg];
    $_SESSION['old']   = $old;
    header('Location: index.php#appointment');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: index.php');
    exit;
}
if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
    back('error', 'Your session expired. Please try again.');
}
if (!empty($_POST['website'])) { // honeypot
    back('success', 'Thank you! Your appointment request has been received.');
}

$in = [];
foreach (['name', 'email', 'phone', 'date', 'service', 'doctor', 'message'] as $k) {
    $in[$k] = trim((string)($_POST[$k] ?? ''));
}

$errors = [];
if ($in['name'] === '' || mb_strlen($in['name']) > 100) $errors[] = 'name';
if (!filter_var($in['email'], FILTER_VALIDATE_EMAIL)) $errors[] = 'a valid email';
if (!preg_match('/^[0-9+()\-\s\/]{6,25}$/', $in['phone'])) $errors[] = 'a valid phone number';
$d = DateTime::createFromFormat('Y-m-d', $in['date']);
if (!$d || $d->format('Y-m-d') !== $in['date']) $errors[] = 'a preferred date';
if (!in_array($in['service'], $formServices, true)) $errors[] = 'a service';
if (!in_array($in['doctor'], $formDoctors, true)) $errors[] = 'a doctor';
if (mb_strlen($in['message']) > 2000) $errors[] = 'a shorter message';

if ($errors) {
    back('error', 'Please provide ' . implode(', ', $errors) . '.', $in);
}

$dir = __DIR__ . '/storage';
if (!is_dir($dir)) mkdir($dir, 0750, true);
$record = $in + ['submitted_at' => date('c'), 'ip' => $_SERVER['REMOTE_ADDR'] ?? ''];
file_put_contents($dir . '/appointments.jsonl', json_encode($record, JSON_UNESCAPED_UNICODE) . PHP_EOL, FILE_APPEND | LOCK_EX);

$_SESSION['csrf'] = bin2hex(random_bytes(16));
back('success', 'Thank you! Your appointment request has been received. We will contact you shortly.');
