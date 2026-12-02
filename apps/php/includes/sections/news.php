<?php /** @var array $news */ ?>
<section class="section" id="news">
  <div class="container">
    <?php $h_title = 'Latest News'; $h_sub = 'Read our freshest clinical insights, oral wellness advice, and dental care blogs.'; include __DIR__ . '/heading.php'; ?>
    <div class="news">
      <?php foreach ($news as [$img, $date, $comments, $titleLines, $lines]): ?>
        <article class="post">
          <div class="post__img"><img src="assets/img/<?= e($img) ?>.jpg" alt=""></div>
          <div class="post__body">
            <div class="post__meta">
              <span><?= icon('news-calendar', 11, 12) ?><?= e($date) ?></span>
              <span><?= icon('news-comment', 12, 11) ?><?= e($comments) ?></span>
            </div>
            <h3><a href="#"><?= implode('<br class="lb"> ', array_map('e', $titleLines)) ?></a></h3>
            <p><?= implode('<br class="lb"> ', array_map('e', $lines)) ?></p>
            <a href="#" class="post__more">READ MORE <?= icon('arrow', 9, 8) ?></a>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>
