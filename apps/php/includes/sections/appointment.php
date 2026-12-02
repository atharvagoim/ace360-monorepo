<?php /** @var array $formServices,$formDoctors */
$flash = $_SESSION['flash'] ?? null; unset($_SESSION['flash']);
$old   = $_SESSION['old'] ?? [];     unset($_SESSION['old']);
$val   = fn(string $k) => e($old[$k] ?? '');
?>
<section class="section section--grey" id="appointment">
  <div class="container container--narrow">
    <?php $h_title = 'Online Appointment'; $h_sub = 'Reserve your consultation in seconds. We look forward to welcoming you.'; include __DIR__ . '/heading.php'; ?>
    <form class="form" action="submit-appointment.php" method="post" novalidate>
      <?php if ($flash): ?>
        <div class="form__flash form__flash--<?= e($flash['type']) ?>" role="alert"><?= e($flash['message']) ?></div>
      <?php endif; ?>
      <input type="hidden" name="csrf" value="<?= e($_SESSION['csrf']) ?>">
      <input type="text" name="website" class="hp" tabindex="-1" autocomplete="off" aria-hidden="true">
      <div class="form__grid">
        <label class="field"><span>YOUR FULL NAME</span>
          <input type="text" name="name" placeholder="e.g. John Doe" value="<?= $val('name') ?>" required></label>
        <label class="field"><span>YOUR EMAIL</span>
          <input type="email" name="email" placeholder="e.g. johndoe@example.com" value="<?= $val('email') ?>" required></label>
        <label class="field"><span>PHONE NUMBER</span>
          <input type="tel" name="phone" placeholder="e.g. +1 234 567 890" value="<?= $val('phone') ?>" required></label>
        <label class="field"><span>PREFERRED DATE</span>
          <input type="date" name="date" value="<?= $val('date') ?>" required></label>
        <label class="field"><span>SELECT SERVICE</span>
          <select name="service"><?php foreach ($formServices as $s): ?><option<?= ($old['service'] ?? '') === $s ? ' selected' : '' ?>><?= e($s) ?></option><?php endforeach; ?></select></label>
        <label class="field"><span>SELECT DOCTOR</span>
          <select name="doctor"><?php foreach ($formDoctors as $d): ?><option<?= ($old['doctor'] ?? '') === $d ? ' selected' : '' ?>><?= e($d) ?></option><?php endforeach; ?></select></label>
        <label class="field field--full"><span>YOUR MESSAGE / SYMPTOMS</span>
          <textarea name="message" placeholder="Briefly specify your oral health condition or requirements..."><?= e($old['message'] ?? '') ?></textarea></label>
      </div>
      <div class="form__submit"><button type="submit" class="btn btn--md">SUBMIT APPOINTMENT REQUEST</button></div>
    </form>
  </div>
</section>
