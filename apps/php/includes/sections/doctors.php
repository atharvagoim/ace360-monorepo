<?php /** @var array $doctors */ ?>
<section class="section" id="doctors">
  <div class="container">
    <?php $h_title = 'Our Expert Doctors'; $h_sub = 'Meet our experienced medical team committed to your oral health and wellbeing.'; include __DIR__ . '/heading.php'; ?>
    <div class="doctors">
      <?php foreach ($doctors as [$name, $role, $img]): ?>
        <article class="doc">
          <div class="doc__photo"><img src="assets/img/<?= e($img) ?>.jpg" alt="Dr. <?= e($name) ?>"></div>
          <div class="doc__body">
            <h4><?= e($name) ?></h4>
            <span class="doc__role"><?= e($role) ?></span>
            <div class="doc__social">
              <a href="#" aria-label="Facebook"><?= icon('doc-facebook') ?></a>
              <a href="#" aria-label="Twitter"><?= icon('doc-twitter') ?></a>
              <a href="#" aria-label="LinkedIn"><?= icon('doc-linkedin') ?></a>
            </div>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="testimonial">
  <div class="testimonial__inner">
    <h2>OUR HAPPY CUSTOMERS</h2>
    <i class="bar"></i>
    <figure>
      <span class="testimonial__avatar"><img src="assets/img/avatar.jpg" alt="Christina Allen"></span>
      <blockquote>"The staff at Sanitorium completely transformed my dental experience. From initial consultation<br class="lb"> to final results, their gentle care and cutting-edge clinic made me feel completely relaxed. I<br class="lb"> could not be prouder of my new smile!"</blockquote>
      <figcaption><strong>CHRISTINA ALLEN</strong><small>Verified Patient</small></figcaption>
    </figure>
  </div>
</section>
