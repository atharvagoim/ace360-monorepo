<?php /** $h_title, $h_sub, $h_tone ('light'|'white') */ ?>
<div class="sec-head<?= !empty($h_white) ? ' sec-head--white' : '' ?>">
  <h2><?= e($h_title) ?></h2>
  <i class="bar"></i>
  <?php if (!empty($h_sub)): ?><p><?= e($h_sub) ?></p><?php endif; ?>
</div>
