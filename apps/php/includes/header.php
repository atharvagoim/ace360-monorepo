<?php /** @var array $site,$nav,$strip */ ?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Sanitorium Dental Clinic — Dental Care For Life</title>
<meta name="description" content="Comprehensive dental care delivered with compassion and advanced technology.">
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

<!-- Top bar -->
<div class="topbar">
  <div class="topbar__inner">
    <div class="topbar__left">
      <span class="topbar__item"><?= icon('phone', 12, 12) ?><span>Call Us: <?= e($site['phone']) ?></span></span>
      <span class="topbar__item"><?= icon('mail', 12, 9) ?><span><?= e($site['email']) ?></span></span>
      <span class="topbar__item"><?= icon('clock', 12, 12) ?><span><?= e($site['hours']) ?></span></span>
    </div>
    <div class="topbar__right">
      <div class="social">
        <a href="#" aria-label="Facebook"><?= icon('facebook') ?></a>
        <a href="#" aria-label="Twitter"><?= icon('twitter') ?></a>
        <a href="#" aria-label="LinkedIn"><?= icon('linkedin') ?></a>
        <a href="#" aria-label="Instagram"><?= icon('instagram') ?></a>
      </div>
      <a href="#appointment" class="btn btn--xs">BOOK APPOINTMENT</a>
    </div>
  </div>
</div>

<!-- Main navigation -->
<header class="nav">
  <div class="nav__inner">
    <a href="index.php" class="logo">
      <span class="logo__mark"><?= icon('logo', 18, 21) ?></span>
      <span class="logo__text">
        <span class="logo__name"><?= e($site['name']) ?></span>
        <span class="logo__tag"><?= e($site['tagline']) ?></span>
      </span>
    </a>
    <button class="nav__toggle" type="button" aria-label="Toggle menu" aria-expanded="false"><span></span><span></span><span></span></button>
    <nav class="nav__links" id="nav-links">
      <?php foreach ($nav as [$label, $href, $active]): ?>
        <a href="<?= e($href) ?>" class="<?= $active ? 'is-active' : '' ?>"><?= e($label) ?></a>
      <?php endforeach; ?>
    </nav>
  </div>
</header>

<!-- Quick contact strip -->
<section class="strip">
  <div class="strip__inner">
    <?php foreach ($strip as [$ic, $label, $value, $iw, $ih]): ?>
      <div class="strip__col">
        <span class="strip__icon"><?= icon($ic, $iw, $ih) ?></span>
        <span class="strip__text"><small><?= e($label) ?></small><strong><?= e($value) ?></strong></span>
      </div>
    <?php endforeach; ?>
  </div>
</section>
