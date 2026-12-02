<?php /** @var array $footerServices,$footerLinks */ ?>
<footer class="footer" id="contact">
  <div class="footer__inner">
    <div class="footer__grid">
      <div class="footer__col footer__about">
        <div class="footer__brand"><?= icon('logo', 18, 21) ?><span>Sanitorium</span></div>
        <p>Sanitorium Dental Clinic brings world-class dental<br class="lb"> practices, passionate specialists, and comforting<br class="lb"> patient support together to elevate oral health for<br class="lb"> every family.</p>
        <div class="footer__social">
          <a href="#" aria-label="Facebook"><?= icon('foot-facebook') ?></a>
          <a href="#" aria-label="Twitter"><?= icon('foot-twitter') ?></a>
          <a href="#" aria-label="Instagram"><?= icon('foot-instagram') ?></a>
          <a href="#" aria-label="LinkedIn"><?= icon('foot-linkedin') ?></a>
        </div>
      </div>

      <div class="footer__col">
        <h4 class="footer__title">OUR SERVICES</h4>
        <ul class="footer__list">
          <?php foreach ($footerServices as $l): ?><li><a href="#services"><?= icon('chevron', 5, 9) ?><?= e($l) ?></a></li><?php endforeach; ?>
        </ul>
      </div>

      <div class="footer__col">
        <h4 class="footer__title">QUICK LINKS</h4>
        <ul class="footer__list">
          <?php $hrefs = ['index.php', '#about', '#doctors', '#news', '#appointment', '#contact'];
          foreach ($footerLinks as $i => $l): ?><li><a href="<?= $hrefs[$i] ?>"><?= icon('chevron', 5, 9) ?><?= e($l) ?></a></li><?php endforeach; ?>
        </ul>
      </div>

      <div class="footer__col footer__contact">
        <h4 class="footer__title">CONTACT US</h4>
        <ul class="footer__info">
          <li class="pin"><?= icon('pin', 9, 14) ?><span>123 Medical Boulevard, Suite 400, New York,<br class="lb"> NY 10001</span></li>
          <li><?= icon('phone', 12, 12) ?><span>+01 234 567 890 / +01 987 654 321</span></li>
          <li><?= icon('mail', 12, 9) ?><span>care@sanitoriumdental.com</span></li>
          <li><?= icon('clock', 12, 12) ?><span>Mon - Sat: 8:00 AM - 7:00 PM</span></li>
        </ul>
      </div>
    </div>

    <div class="footer__bar">
      <span>© 2024 Sanitorium Dental Clinic. All Rights Reserved.</span>
      <span>Dental Health Care &amp; Implant Center</span>
    </div>
  </div>
</footer>
<script src="assets/js/main.js"></script>
</body>
</html>
