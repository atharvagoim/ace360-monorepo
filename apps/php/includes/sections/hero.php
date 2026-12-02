<?php /** @var array $promo */ ?>
<section class="hero">
  <div class="hero__bg"><img src="assets/img/hero.jpg" alt="Smiling woman holding fresh red apple"></div>
  <div class="hero__fade"></div>
  <div class="hero__inner">
    <div class="hero__content">
      <span class="badge">BEST DENTAL HEALTH CENTER</span>
      <h1>DENTAL CARE <span>FOR</span><br><span>LIFE</span></h1>
      <p>Comprehensive dental care delivered with compassion and advanced<br class="lb"> technology. Transform your smile with our expert specialists in a gentle,<br class="lb"> welcoming environment.</p>
      <div class="hero__actions">
        <a href="#appointment" class="btn btn--lg btn--glow">BOOK APPOINTMENT</a>
        <a href="#services" class="btn btn--lg btn--outline">OUR SERVICES</a>
      </div>
    </div>
  </div>
</section>

<section class="promo">
  <div class="promo__grid">
    <?php foreach ($promo as [$tone, $ic, $iw, $ih, $title, $lines]): ?>
      <article class="promo__card promo__card--<?= $tone ?>">
        <span class="promo__icon"><?= icon($ic, $iw, $ih) ?></span>
        <h3><?= e($title) ?></h3>
        <p><?= implode('<br class="lb"> ', array_map('e', $lines)) ?></p>
      </article>
    <?php endforeach; ?>
  </div>
</section>
