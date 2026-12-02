<?php /** @var array $services */ ?>
<section class="section section--services" id="services">
  <div class="container">
    <?php $h_title = 'Our Clinic Services'; $h_sub = 'Delivering comprehensive modern dental solutions tailored to your unique smile.'; include __DIR__ . '/heading.php'; ?>
    <div class="services">
      <?php foreach ($services as [$ic, $iw, $ih, $title, $lines]): ?>
        <article class="svc">
          <span class="svc__icon"><?= icon($ic, $iw, $ih) ?></span>
          <h3><?= e($title) ?></h3>
          <p><?= implode('<br class="lb"> ', array_map('e', $lines)) ?></p>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>
