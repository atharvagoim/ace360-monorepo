(function () {
  const $ = (s, r = document) => r.querySelector(s);
  const $$ = (s, r = document) => [...r.querySelectorAll(s)];
  const money = n => '$' + Number(n).toFixed(2);

  const open = id => { const m = document.getElementById(id); m.classList.add('open'); m.setAttribute('aria-hidden', 'false'); const f = $('input,select,textarea,button', m); f && f.focus(); };
  const close = m => { m.classList.remove('open'); m.setAttribute('aria-hidden', 'true'); };

  $$('[data-open]').forEach(b => b.addEventListener('click', () => open(b.dataset.open)));
  $$('.overlay').forEach(o => {
    o.addEventListener('mousedown', e => { if (e.target === o) close(o); });
    $$('[data-close]', o).forEach(b => b.addEventListener('click', () => close(o)));
  });
  document.addEventListener('keydown', e => { if (e.key === 'Escape') $$('.overlay.open').forEach(close); });

  // select all
  const all = $('#check-all');
  if (all) all.addEventListener('change', () => $$('.row-check').forEach(c => { c.checked = all.checked; c.closest('tr').classList.toggle('row-selected', c.checked); }));
  $$('.row-check').forEach(c => c.addEventListener('change', () => c.closest('tr').classList.toggle('row-selected', c.checked)));

  // edit
  let current = null;
  $$('[data-edit]').forEach(b => b.addEventListener('click', () => {
    const p = current = JSON.parse(b.dataset.edit);
    $('#edit-form').action = '/products/' + p.id;
    $('#e-title').textContent = p.name;
    $('#e-id').textContent = 'ID: #PRD-' + String(p.id).padStart(3, '0');
    $('#e-mod').textContent = 'Last modified ' + p.updated + ' by Alex';
    $('#e-name').value = p.name; $('#e-sku').value = p.sku; $('#e-cat').value = p.category;
    $('#e-reg').value = p.regular_price; $('#e-sale').value = p.sale_price ?? '';
    $('#e-stock').value = p.stock; $('#e-low').value = p.low_stock_threshold; $('#e-desc').value = p.description ?? '';
    const on = p.status === 'active';
    $('#e-toggle').checked = on; syncStatus();
    open('modal-edit');
  }));
  function syncStatus() {
    const on = $('#e-toggle').checked;
    $('#e-status').value = on ? 'active' : 'inactive';
    $('#e-stat-t').textContent = on ? 'Active (Visible in Storefronts)' : 'Inactive (Hidden from Storefronts)';
  }
  const tg = $('#e-toggle'); tg && tg.addEventListener('change', syncStatus);
  const cp = $('#e-copy'); cp && cp.addEventListener('click', () => navigator.clipboard && navigator.clipboard.writeText($('#e-sku').value));

  // delete
  const dcheck = $('#d-check'), dsubmit = $('#d-submit');
  function openDelete(p) {
    $('#delete-form').action = '/products/' + p.id;
    $('#d-title').textContent = p.name; $('#d-name').textContent = p.name; $('#d-sku').textContent = p.sku;
    $('#d-cat').textContent = p.category; $('#d-stock').textContent = p.stock + ' units';
    $('#d-id').textContent = '#' + (68900 + Number(p.id)) + '-MYSQL'; $('#d-price').textContent = money(p.regular_price);
    dcheck.checked = false; dsubmit.disabled = true;
    open('modal-delete');
  }
  $$('[data-delete]').forEach(b => b.addEventListener('click', () => openDelete(JSON.parse(b.dataset.delete))));
  const ed = $('#e-del'); ed && ed.addEventListener('click', () => { close($('#modal-edit')); openDelete(current); });
  dcheck && dcheck.addEventListener('change', () => dsubmit.disabled = !dcheck.checked);

  // add modal
  $$('#modal-add .radio input').forEach(r => r.addEventListener('change', () => {
    $$('#modal-add .radio').forEach(l => l.classList.toggle('on', l.querySelector('input').checked));
  }));
  const gen = $('#gen-sku');
  gen && gen.addEventListener('click', () => {
    const pre = ($('#modal-add [name=category]').value.slice(0, 3) || 'SKU').toUpperCase();
    $('#add-sku').value = pre + '-' + Math.random().toString(36).slice(2, 5).toUpperCase() + '-' + new Date().getFullYear();
  });
  const desc = $('#add-desc'), cnt = $('#desc-count');
  const upd = () => cnt.textContent = desc.value.length + ' / 2000 chars';
  desc && (desc.addEventListener('input', upd), upd());

  // toast
  const t = $('#toast');
  if (t) {
    const hide = () => { t.classList.add('out'); setTimeout(() => t.remove(), 300); };
    $('[data-close-toast]', t).addEventListener('click', hide); setTimeout(hide, 5000);
  }
})();
