<?php /** @var array $welcomeFeatures */ ?>
<section class="section" id="about">
  <div class="container">
    <?php $h_title = 'Welcome to Sanitorium'; $h_sub = 'Exceptional dental craftsmanship backed by modern clinical expertise.'; include __DIR__ . '/heading.php'; ?>
    <div class="welcome">
      <div class="welcome__img"><img src="assets/img/welcome.jpg" alt="Dentist examining patient in clinic"></div>
      <div class="welcome__text">
        <p class="welcome__lead">For more than a decade, Sanitorium Dental Clinic has stood as a hallmark of clinical<br class="lb"> excellence and patient-focused oral healthcare. We blend state-of-the-art dental technology<br class="lb"> with warm, individualized patient attention to guarantee seamless, pain-free dental visits.</p>
        <ul class="features">
          <?php foreach ($welcomeFeatures as [$ic, $iw, $ih, $title, $lines]): ?>
            <li>
              <span class="features__icon"><?= icon($ic, $iw, $ih) ?></span>
              <div><h4><?= e($title) ?></h4><p><?= implode('<br class="lb"> ', array_map('e', $lines)) ?></p></div>
            </li>
          <?php endforeach; ?>
        </ul>
        <div class="welcome__btn"><a href="#about" class="btn btn--md">READ MORE ABOUT US</a></div>
      </div>
    </div>
  </div>
</section>
