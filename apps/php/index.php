<?php
session_start();
if (empty($_SESSION['csrf'])) {
    $_SESSION['csrf'] = bin2hex(random_bytes(16));
}
require __DIR__ . '/includes/data.php';
require __DIR__ . '/includes/header.php';
require __DIR__ . '/includes/sections/hero.php';
require __DIR__ . '/includes/sections/welcome.php';
require __DIR__ . '/includes/sections/services.php';
require __DIR__ . '/includes/sections/advantages.php';
require __DIR__ . '/includes/sections/doctors.php';
require __DIR__ . '/includes/sections/news.php';
require __DIR__ . '/includes/sections/appointment.php';
require __DIR__ . '/includes/footer.php';
