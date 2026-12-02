<?php /** @var array $advantages,$stats */ ?>
<section class="section" id="advantages">
  <div class="container">
    <?php $h_title = 'Our Advantages'; $h_sub = 'Why thousands of families trust us for their ongoing dental health.'; include __DIR__ . '/heading.php'; ?>
    <div class="adv">
      <?php foreach ($advantages as [$ic, $iw, $ih, $titleLines, $lines]): ?>
        <article class="adv__card">
          <span class="adv__icon"><?= icon($ic, $iw, $ih) ?></span>
          <h4><?= implode('<br class="lb"> ', array_map('e', $titleLines)) ?></h4>
          <p><?= implode('<br class="lb"> ', array_map('e', $lines)) ?></p>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="stats">
  <div class="stats__grid">
    <?php foreach ($stats as [$num, $label]): ?>
      <div class="stat"><span class="stat__circle"><b><?= e($num) ?></b></span><span class="stat__label"><?= e($label) ?></span></div>
    <?php endforeach; ?>
  </div>
</section>
