(function () {
  var t = document.querySelector('.nav__toggle'), n = document.getElementById('nav-links');
  if (!t || !n) return;
  t.addEventListener('click', function () {
    var o = n.classList.toggle('is-open');
    t.setAttribute('aria-expanded', o ? 'true' : 'false');
  });
  n.addEventListener('click', function (e) { if (e.target.tagName === 'A') n.classList.remove('is-open'); });
})();
