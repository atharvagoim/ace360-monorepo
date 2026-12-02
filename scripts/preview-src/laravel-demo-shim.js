/* Static preview of the Laravel Product List. The real app saves to SQLite via ProductController;
   here Add / Edit / Delete / filters run in the browser (state kept in window.name, so it survives reloads in this tab). */
(function () {
  var KEY = 'ace360-lv:';
  var $ = function (s, r) { return (r || document).querySelector(s); };
  var $$ = function (s, r) { return Array.prototype.slice.call((r || document).querySelectorAll(s)); };
  var esc = function (s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); };

  var tbody = $('table.tbl tbody');
  var store = (function () { try { if (window.name.indexOf(KEY) === 0) return JSON.parse(window.name.slice(KEY.length)); } catch (e) {} return null; })();
  var seedRows = $$('[data-edit]', tbody).map(function (b) { return JSON.parse(b.getAttribute('data-edit')); });
  var st = store || { products: seedRows, filters: { q: '', category: '', status: '' }, toast: null };
  function save() { try { window.name = KEY + JSON.stringify(st); } catch (e) {} }

  // reusable markup pulled from the server-rendered page
  var firstRow = $('tr', tbody);
  var actBtns = firstRow ? $$('.c-act button', firstRow).map(function (b) { return b.innerHTML; }) : ['', '', ''];
  var thumbs = {}; var anyThumb = firstRow ? $('.thumb', firstRow).innerHTML : '';
  $$('tr', tbody).forEach(function (tr, i) { var p = seedRows[i]; if (p) thumbs[p.category] = { bg: $('.thumb', tr).style.background, svg: $('.thumb', tr).innerHTML }; });
  var toastIcon = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="m8 12 3 3 5-6"/></svg>';
  var toastX = '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M18 6 6 18M6 6l12 12"/></svg>';

  function row(p, i, noFilter) {
    var low = p.stock > 0 && p.stock <= p.low_stock_threshold;
    var pct = Math.min(100, Math.round(p.stock / 200 * 100));
    var th = thumbs[p.category] || { bg: '#e5e7eb', svg: anyThumb };
    var pill = p.status === 'active' ? '<span class="pill pill-active"><i></i>Active</span>' : p.status === 'draft' ? '<span class="pill pill-draft"><i></i>Draft</span>' : '<span class="pill pill-inactive"><i></i>Inactive</span>';
    var first = i === 0 && noFilter;
    var payload = esc(JSON.stringify(Object.assign({}, p, { updated: 'just now' })));
    return '<tr class="' + (first ? 'row-selected' : '') + '"><td class="c-chk"><input type="checkbox" class="row-check"' + (first ? ' checked' : '') + '></td>' +
      '<td><span class="thumb" style="background:' + th.bg + '">' + th.svg + '</span></td>' +
      '<td><div class="p-name">' + esc(p.name) + '</div><div class="p-sku">SKU: ' + esc(p.sku) + '</div></td>' +
      '<td><span class="chip">' + esc(p.category) + '</span></td>' +
      '<td class="p-price">$' + Number(p.regular_price).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 }) + '</td>' +
      '<td><div class="stock-t ' + (low ? 'low' : '') + '">' + esc(p.stock) + ' in stock</div><div class="bar"><i class="' + (low ? 'low' : '') + '" style="width:' + pct + '%"></i></div></td>' +
      '<td>' + pill + '</td>' +
      '<td class="c-act"><button type="button" class="act" aria-label="View">' + actBtns[0] + '</button>' +
      '<button type="button" class="act" aria-label="Edit" data-edit="' + payload + '">' + actBtns[1] + '</button>' +
      '<button type="button" class="act" aria-label="Delete" data-delete="' + payload + '">' + actBtns[2] + '</button></td></tr>';
  }

  function visible() {
    var f = st.filters, q = (f.q || '').toLowerCase();
    return st.products.filter(function (p) {
      return (!q || p.name.toLowerCase().indexOf(q) > -1 || p.sku.toLowerCase().indexOf(q) > -1) && (!f.category || p.category === f.category) && (!f.status || p.status === f.status);
    });
  }

  var list = visible(); var noFilter = !st.filters.q && !st.filters.category && !st.filters.status;
  tbody.innerHTML = list.length ? list.map(function (p, i) { return row(p, i, noFilter); }).join('') : '<tr><td colspan="8" class="empty">No products match your filters. Clear the search or add a product.</td></tr>';
  var foot = $('.foot-l b:nth-of-type(2)'); if (foot) foot.textContent = list.length;
  $$('input[name=q]').forEach(function (i) { i.value = st.filters.q || ''; });
  var cs = $('select[name=category]'), ss = $('select[name=status]'); if (cs) cs.value = st.filters.category || ''; if (ss) ss.value = st.filters.status || '';

  // toast (app.js auto-hides it)
  if (st.toast) {
    var t = document.createElement('div'); t.className = 'toast'; t.id = 'toast'; t.setAttribute('role', 'status');
    t.innerHTML = '<span class="toast-ic">' + toastIcon + '</span><div class="toast-b"><div class="toast-t">' + esc(st.toast[0]) + '</div><div class="toast-s">' + esc(st.toast[1]) + '</div></div><button type="button" class="toast-x" data-close-toast aria-label="Dismiss">' + toastX + '</button>';
    document.body.appendChild(t); st.toast = null; save();
  }

  function done(title, sub) { st.toast = [title, sub]; save(); location.reload(); }
  function num(v) { return v === '' || v == null ? null : Number(v); }
  function fromForm(f, submitter) {
    var d = new FormData(f), statuses = d.getAll('status');
    return { name: String(d.get('name') || '').trim(), sku: String(d.get('sku') || '').trim(), category: d.get('category'),
      regular_price: Number(d.get('regular_price') || 0), sale_price: num(d.get('sale_price')), stock: parseInt(d.get('stock') || 0, 10),
      low_stock_threshold: parseInt(d.get('low_stock_threshold') || 0, 10), status: (submitter && submitter.name === 'status' ? submitter.value : statuses[statuses.length - 1]) || 'active', description: d.get('description') || '' };
  }
  function idOf(f) { var m = (f.getAttribute('action') || '').match(/(\d+)$/); return m ? Number(m[1]) : null; }
  function dup(sku, id) { return st.products.some(function (p) { return p.sku.toLowerCase() === sku.toLowerCase() && p.id !== id; }); }

  // forms: capture phase so nothing tries to POST to a server
  document.addEventListener('submit', function (e) {
    var f = e.target; e.preventDefault(); e.stopImmediatePropagation();
    if (f.id === 'edit-form') {
      var id = idOf(f), d = fromForm(f, e.submitter);
      if (dup(d.sku, id)) return done('SKU already exists', 'Choose a unique SKU and try again');
      st.products = st.products.map(function (p) { return p.id === id ? Object.assign({}, p, d) : p; });
      return done("Product '" + d.name + "' updated successfully", 'Changes synchronized to multi-channel inventory');
    }
    if (f.id === 'delete-form') {
      var did = idOf(f), gone = st.products.filter(function (p) { return p.id === did; })[0];
      st.products = st.products.filter(function (p) { return p.id !== did; });
      return done("Product '" + (gone ? gone.name : '') + "' deleted", 'Catalog sync to connected stores has been stopped');
    }
    if ((f.getAttribute('method') || '').toUpperCase() === 'POST') {
      var n = fromForm(f, e.submitter);
      if (dup(n.sku, null)) return done('SKU already exists', 'Choose a unique SKU and try again');
      n.id = st.products.reduce(function (m, p) { return Math.max(m, p.id); }, 0) + 1;
      st.products.push(n);
      return done("Product '" + n.name + "' created successfully", 'Catalog entry added to multi-channel inventory');
    }
    // GET filter forms
    var src = f.querySelector('input[name=q]');
    st.filters = { q: src ? src.value.trim() : st.filters.q, category: cs ? cs.value : '', status: ss ? ss.value : '' };
    save(); location.reload();
  }, true);
  [cs, ss].forEach(function (s) { if (s) s.addEventListener('change', function () { s.form.dispatchEvent(new Event('submit', { cancelable: true, bubbles: true })); }); });
})();
