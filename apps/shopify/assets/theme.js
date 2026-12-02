/* Urban Threads — theme scripts (vanilla JS, no dependencies) */
(function () {
  'use strict';
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

  /* ------------------------------------------------------------------ cart */
  function setCartCount(n) {
    $$('[data-cart-count]').forEach(function (el) {
      el.textContent = n;
      el.hidden = !n;
    });
  }
  function refreshCart() {
    return fetch('/cart.js', { headers: { Accept: 'application/json' } })
      .then(function (r) { return r.json(); })
      .then(function (c) { setCartCount(c.item_count); return c; });
  }
  function addItems(items) {
    return fetch('/cart/add.js', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
      body: JSON.stringify({ items: items })
    }).then(function (r) {
      return r.json().then(function (d) {
        if (!r.ok) { throw new Error(d.description || d.message || 'Could not add to bag'); }
        return d;
      });
    }).then(function (d) { return refreshCart().then(function () { return d; }); });
  }

  /* -------------------------------------------------------------- wishlist */
  var WL_KEY = 'ut_wishlist';
  function wlGet() { try { return JSON.parse(localStorage.getItem(WL_KEY)) || []; } catch (e) { return []; } }
  function wlSet(a) { try { localStorage.setItem(WL_KEY, JSON.stringify(a)); } catch (e) {} }
  function wlRender() {
    var list = wlGet();
    $$('[data-wishlist-toggle]').forEach(function (b) {
      var on = list.indexOf(b.getAttribute('data-wishlist-toggle')) > -1;
      b.classList.toggle('is-on', on);
      b.setAttribute('aria-pressed', on ? 'true' : 'false');
    });
    $$('[data-wishlist-count]').forEach(function (el) {
      el.textContent = list.length;
      el.hidden = !list.length;
    });
  }
  document.addEventListener('click', function (e) {
    var t = e.target.closest('[data-wishlist-toggle]');
    if (t) {
      e.preventDefault();
      var h = t.getAttribute('data-wishlist-toggle');
      var list = wlGet();
      var i = list.indexOf(h);
      if (i > -1) list.splice(i, 1); else list.push(h);
      wlSet(list); wlRender();
      return;
    }
    if (e.target.closest('[data-wishlist-link]')) e.preventDefault();
  });

  /* ----------------------------------------------------------- collection */
  function initCollection(root) {
    var grid = $('[data-grid]', root);
    if (!grid) return;
    var cards = $$('[data-pcard]', grid);
    var pageSize = parseInt(root.getAttribute('data-page-size'), 10) || 9;
    var CATS = ['t-shirts', 'jeans', 'shirts'];
    var state = { pristine: true, tab: 'all', page: 1, viewAll: false, sort: 'featured' };
    var sortEl = $('[data-sort]', root);
    var chipsEl = $('[data-chips]', root);
    var pagesEl = $('[data-pages]', root);
    var shownEl = $('[data-shown]', root);
    var viewAllBtn = $('[data-view-all]', root);
    var emptyEl = $('[data-empty]', root);
    var filtersEl = $('[data-filters]', root);
    var totalEls = $$('.pager__status [data-total-count]', root);
    var pagerEl = $('[data-pager]', root);

    function checked(sel) { return $$(sel, filtersEl).filter(function (i) { return i.checked; }).map(function (i) { return i.value; }); }
    function on(sel) { return $$(sel + '.is-on', filtersEl).map(function (b) { return b.getAttribute('data-value'); }); }

    function read() {
      if (state.pristine) {
        return { cats: checked('input[data-f="cat"]'), price: '', sizes: [], colors: [], fabrics: [], instock: false, onsale: false, gender: '' };
      }
      var price = $('input[data-f="price"]:checked', filtersEl);
      return {
        cats: checked('input[data-f="cat"]'),
        price: price ? price.value : '',
        sizes: on('[data-f="size"]'),
        colors: on('[data-f="color"]'),
        fabrics: checked('input[data-f="fabric"]'),
        instock: $('input[data-f="instock"]', filtersEl).checked,
        onsale: $('input[data-f="onsale"]', filtersEl).checked,
        gender: state.gender || ''
      };
    }

    function match(card, f) {
      var d = card.dataset;
      if (state.tab === 'best' && d.badge.indexOf('best seller') < 0) return false;
      if (f.cats.length && f.cats.length < CATS.length && f.cats.indexOf(d.category) < 0) return false;
      if (f.price) {
        var r = f.price.split('-'), p = parseFloat(d.price);
        if (p < +r[0] || p > +r[1]) return false;
      }
      if (f.sizes.length) {
        var sz = d.sizes.split('|');
        if (!f.sizes.some(function (s) { return sz.indexOf(s) > -1; })) return false;
      }
      if (f.colors.length) {
        var cs = d.colors.split('|');
        if (!f.colors.some(function (c) { return cs.some(function (x) { return x && x.indexOf(c) > -1; }); })) return false;
      }
      if (f.fabrics.length && f.fabrics.indexOf(d.fabric) < 0) return false;
      if (f.instock && d.instock !== 'true') return false;
      if (f.onsale && d.onsale !== 'true') return false;
      if (f.gender && d.gender !== f.gender) return false;
      return true;
    }

    function sorted(list) {
      var s = state.sort, a = list.slice();
      var by = {
        'price-asc': function (x, y) { return x.dataset.price - y.dataset.price; },
        'price-desc': function (x, y) { return y.dataset.price - x.dataset.price; },
        'newest': function (x, y) { return y.dataset.created - x.dataset.created; },
        'title-asc': function (x, y) { return x.dataset.title.localeCompare(y.dataset.title); },
        'featured': function (x, y) { return x.dataset.index - y.dataset.index; }
      };
      return a.sort(by[s] || by.featured);
    }

    function describeChips(f) {
      var out = [];
      if (f.gender) out.push({ key: 'gender', label: 'Men' });
      if (f.instock) out.push({ key: 'instock', label: 'In Stock' });
      if (f.onsale) out.push({ key: 'onsale', label: 'On Sale' });
      if (f.price) out.push({ key: 'price', label: $('input[data-f="price"]:checked', filtersEl).parentNode.textContent.trim() });
      f.sizes.forEach(function (s) { out.push({ key: 'size:' + s, label: 'Size ' + s.toUpperCase() }); });
      f.colors.forEach(function (c) { out.push({ key: 'color:' + c, label: c.replace(/\b\w/g, function (m) { return m.toUpperCase(); }) }); });
      f.fabrics.forEach(function (c) { out.push({ key: 'fabric:' + c, label: c.replace(/\b\w/g, function (m) { return m.toUpperCase(); }) }); });
      if (f.cats.length && f.cats.length < CATS.length) f.cats.forEach(function (c) { out.push({ key: 'cat:' + c, label: c.replace('t-shirts', 'T-Shirts').replace(/^\w/, function (m) { return m.toUpperCase(); }) }); });
      return out;
    }

    function renderChips(f) {
      if (state.pristine || !chipsEl) return;
      var clear = $('[data-clear-all]', chipsEl);
      $$('.chip', chipsEl).forEach(function (c) { c.remove(); });
      describeChips(f).forEach(function (c) {
        var b = document.createElement('button');
        b.type = 'button'; b.className = 'chip'; b.setAttribute('data-chip', c.key);
        b.innerHTML = c.label + ' <span aria-hidden="true">×</span>';
        chipsEl.insertBefore(b, clear);
      });
    }

    function renderPager(total, pages) {
      totalEls.forEach(function (e) { e.textContent = total; });
      pagesEl.innerHTML = '';
      if (!state.viewAll && pages > 1) {
        for (var i = 1; i <= pages; i++) {
          var b = document.createElement('button');
          b.type = 'button'; b.textContent = i; b.setAttribute('data-page', i);
          if (i === state.page) { b.className = 'is-active'; b.setAttribute('aria-current', 'page'); }
          pagesEl.appendChild(b);
        }
        var n = document.createElement('button');
        n.type = 'button'; n.setAttribute('data-page', 'next');
        n.innerHTML = 'Next →';
        if (state.page >= pages) n.disabled = true;
        pagesEl.appendChild(n);
      }
      viewAllBtn.hidden = total <= pageSize;
      viewAllBtn.textContent = state.viewAll ? 'Show Fewer Products' : 'View All ' + total + ' Products';
    }

    function apply() {
      var f = read();
      var list = sorted(cards.filter(function (c) { return match(c, f); }));
      var total = list.length;
      var pages = Math.max(1, Math.ceil(total / pageSize));
      if (state.page > pages) state.page = pages;
      var start = state.viewAll ? 0 : (state.page - 1) * pageSize;
      var end = state.viewAll ? total : start + pageSize;
      cards.forEach(function (c) { c.hidden = true; });
      list.forEach(function (c, i) {
        grid.appendChild(c);
        c.hidden = !(i >= start && i < end);
      });
      if (shownEl) shownEl.textContent = Math.min(end, total) - start;
      if (emptyEl) emptyEl.hidden = total > 0;
      pagerEl.style.display = total ? '' : 'none';
      renderPager(total, pages);
      renderChips(f);
    }

    function resetUI() {
      $$('input[data-f="cat"]', filtersEl).forEach(function (i) { i.checked = true; });
      $$('input[data-f="price"]', filtersEl).forEach(function (i) { i.checked = false; });
      $$('input[data-f="fabric"],input[data-f="instock"],input[data-f="onsale"]', filtersEl).forEach(function (i) { i.checked = false; });
      $$('[data-f="size"],[data-f="color"]', filtersEl).forEach(function (b) { b.classList.remove('is-on'); b.setAttribute('aria-pressed', 'false'); });
      state.gender = '';
    }

    function leavePristine() {
      if (!state.pristine) return;
      state.pristine = false;
      var catsBefore = checked('input[data-f="cat"]');
      resetUI();
      $$('input[data-f="cat"]', filtersEl).forEach(function (i) { i.checked = catsBefore.indexOf(i.value) > -1; });
    }

    function syncTabFromCats() {
      var c = checked('input[data-f="cat"]');
      var t = (c.length === 1) ? c[0] : 'all';
      if (state.tab === 'new' || state.tab === 'best') return;
      state.tab = t;
      $$('[data-tab]', root).forEach(function (b) { b.classList.toggle('is-active', b.getAttribute('data-tab') === t); });
    }

    /* sidebar controls */
    filtersEl.addEventListener('change', function (e) {
      var el = e.target, kind = el.getAttribute('data-f');
      if (!kind) return;
      var keep = null;
      if (kind !== 'cat') {
        keep = { el: el, checked: el.checked };
        leavePristine();
        if (keep.el.type === 'radio') keep.el.checked = true;
        else if (keep.checked) keep.el.checked = true;
      }
      state.page = 1; state.viewAll = false;
      if (kind === 'cat') syncTabFromCats();
      apply();
    });
    filtersEl.addEventListener('click', function (e) {
      var b = e.target.closest('button[data-f]');
      if (!b) return;
      var wasOn = b.classList.contains('is-on');
      leavePristine();
      var now = state.pristine ? !wasOn : !b.classList.contains('is-on') ;
      b.classList.toggle('is-on', now);
      b.setAttribute('aria-pressed', now ? 'true' : 'false');
      state.page = 1; state.viewAll = false;
      apply();
    });

    /* chips + clear all */
    chipsEl.addEventListener('click', function (e) {
      var clear = e.target.closest('[data-clear-all]');
      if (clear) { state.pristine = false; resetUI(); state.tab = 'all'; syncTabFromCats(); state.page = 1; state.viewAll = false; apply(); return; }
      var chip = e.target.closest('[data-chip]');
      if (!chip) return;
      var key = chip.getAttribute('data-chip');
      var wasPristine = state.pristine;
      leavePristine();
      if (wasPristine) { state.page = 1; state.viewAll = false; apply(); return; }
      var p = key.split(':'), k = p[0], v = p.slice(1).join(':');
      if (k === 'instock' || k === 'onsale') { $('input[data-f="' + k + '"]', filtersEl).checked = false; }
      else if (k === 'price') { $$('input[data-f="price"]', filtersEl).forEach(function (i) { i.checked = false; }); }
      else if (k === 'size' || k === 'color') { var b = $('[data-f="' + k + '"][data-value="' + v + '"]', filtersEl); if (b) { b.classList.remove('is-on'); b.setAttribute('aria-pressed', 'false'); } }
      else if (k === 'fabric') { var i = $('input[data-f="fabric"][value="' + v + '"]', filtersEl); if (i) i.checked = false; }
      else if (k === 'cat') { $$('input[data-f="cat"]', filtersEl).forEach(function (i) { i.checked = true; }); syncTabFromCats(); }
      else if (k === 'gender') { state.gender = ''; }
      state.page = 1; state.viewAll = false;
      apply();
    });

    /* tabs */
    $('[data-tabs]', root).addEventListener('click', function (e) {
      var t = e.target.closest('[data-tab]');
      if (!t) return;
      var v = t.getAttribute('data-tab');
      state.tab = v;
      $$('[data-tab]', root).forEach(function (b) { b.classList.toggle('is-active', b === t); });
      if (CATS.indexOf(v) > -1) { $$('input[data-f="cat"]', filtersEl).forEach(function (i) { i.checked = i.value === v; }); }
      else { $$('input[data-f="cat"]', filtersEl).forEach(function (i) { i.checked = true; }); }
      if (v === 'new') { state.sort = 'newest'; sortEl.value = 'newest'; }
      else if (state.sort === 'newest' && sortEl.value === 'newest') { state.sort = 'featured'; sortEl.value = 'featured'; }
      state.page = 1; state.viewAll = false;
      apply();
    });

    /* sort */
    sortEl.addEventListener('change', function () { state.sort = sortEl.value; state.page = 1; apply(); });

    /* pagination */
    pagesEl.addEventListener('click', function (e) {
      var b = e.target.closest('[data-page]');
      if (!b || b.disabled) return;
      var v = b.getAttribute('data-page');
      state.page = v === 'next' ? state.page + 1 : parseInt(v, 10);
      apply();
      var top = grid.getBoundingClientRect().top + window.pageYOffset - 140;
      window.scrollTo({ top: top, behavior: 'smooth' });
    });
    viewAllBtn.addEventListener('click', function () { state.viewAll = !state.viewAll; state.page = 1; apply(); });

    /* collapsible filter groups: handled natively by <details> */
    apply();
  }

  /* ------------------------------------------------------ home featured tabs */
  function initFeatured(root) {
    var tabs = $$('[data-ftab]', root);
    var cards = $$('.pcard', root);
    tabs.forEach(function (t) {
      t.addEventListener('click', function () {
        var v = t.getAttribute('data-ftab');
        tabs.forEach(function (x) { x.classList.toggle('is-active', x === t); });
        cards.forEach(function (c) { c.hidden = v !== 'all' && c.getAttribute('data-gender') !== v; });
      });
    });
  }

  /* ------------------------------------------------------------- money fmt */
  function formatMoney(cents, fmt) {
    fmt = fmt || '₹{{amount_no_decimals}}';
    var whole = cents % 100 === 0;
    function num(c, dec, thou, decSep) {
      var s = (c / 100).toFixed(dec).split('.');
      s[0] = s[0].replace(/(\d)(?=(\d\d\d)+(?!\d))/g, '$1' + thou);
      return s[0] + (s[1] ? decSep + s[1] : '');
    }
    var m = fmt.match(/\{\{\s*(\w+)\s*\}\}/);
    var type = m ? m[1] : 'amount';
    var v;
    switch (type) {
      case 'amount_no_decimals': v = num(cents, 0, ',', '.'); break;
      case 'amount_with_comma_separator': v = whole ? num(cents, 0, '.', ',') : num(cents, 2, '.', ','); break;
      case 'amount_no_decimals_with_comma_separator': v = num(cents, 0, '.', ','); break;
      case 'amount_no_decimals_with_space_separator': v = num(cents, 0, ' ', '.'); break;
      default: v = whole ? num(cents, 0, ',', '.') : num(cents, 2, ',', '.');
    }
    return fmt.replace(/\{\{\s*\w+\s*\}\}/, v);
  }

  /* --------------------------------------------------------------- product */
  function initProduct(root) {
    var jsonEl = $('[data-product-json]', root);
    if (!jsonEl) return;
    var product = JSON.parse(jsonEl.textContent);
    var moneyFmt = '';
    try { moneyFmt = JSON.parse($('[data-money-format]', root).textContent); } catch (e) {}
    var form = $('[data-product-form]', root);
    var idInput = $('[data-variant-id]', root);
    var addBtn = $('[data-add-to-bag]', root);
    var addLabel = $('[data-add-label]', root);
    var buyBtn = $('[data-buy-now]', root);
    var msg = $('[data-form-msg]', root);
    var qty = $('[data-qty-input]', root);

    function selectedOptions() {
      var out = [];
      $$('[data-option-position]:checked', form).forEach(function (i) { out[+i.getAttribute('data-option-position') - 1] = i.value; });
      return out;
    }
    function findVariant(opts) {
      return product.variants.filter(function (v) {
        return opts.every(function (o, i) { return v.options[i] === o; });
      })[0];
    }
    function setMsg(text, err) {
      msg.hidden = !text; msg.textContent = text || '';
      msg.classList.toggle('is-error', !!err);
    }
    function onVariantChange() {
      var opts = selectedOptions();
      var v = findVariant(opts);
      $$('[data-selected-label]', root).forEach(function (el) {
        var pos = +el.getAttribute('data-selected-label');
        if (opts[pos - 1]) el.textContent = opts[pos - 1];
      });
      if (!v) { addBtn.disabled = true; buyBtn.disabled = true; addLabel.textContent = 'UNAVAILABLE'; return; }
      idInput.value = v.id;
      $('[data-price]', root).textContent = formatMoney(v.price, moneyFmt);
      var onSale = v.compare_at_price && v.compare_at_price > v.price;
      $('[data-mrp]', root).hidden = !onSale;
      $('[data-save]', root).hidden = !onSale;
      if (onSale) {
        $('[data-mrp-value]', root).textContent = formatMoney(v.compare_at_price, moneyFmt);
        $('[data-save-amount]', root).textContent = formatMoney(v.compare_at_price - v.price, moneyFmt);
        $('[data-save-pct]', root).textContent = Math.round((v.compare_at_price - v.price) * 100 / v.compare_at_price);
      }
      var sku = $('[data-sku]', root); if (sku) sku.textContent = v.sku || '';
      addBtn.disabled = !v.available; buyBtn.disabled = !v.available;
      addLabel.textContent = v.available ? 'ADD TO BAG' : 'SOLD OUT';
      if (v.featured_media) {
        var media = (product.media || []).filter(function (m) { return m.id === v.featured_media.id; })[0];
        var img = $('[data-main-image]', root);
        if (media && img && img.tagName === 'IMG') img.src = media.src;
      }
      if (window.history && history.replaceState) {
        var u = new URL(window.location.href); u.searchParams.set('variant', v.id);
        history.replaceState({}, '', u.toString());
      }
    }
    $$('[data-option-position]', form).forEach(function (i) { i.addEventListener('change', onVariantChange); });

    /* qty */
    $('[data-qty-minus]', root).addEventListener('click', function () { qty.value = Math.max(1, (parseInt(qty.value, 10) || 1) - 1); });
    $('[data-qty-plus]', root).addEventListener('click', function () { qty.value = (parseInt(qty.value, 10) || 1) + 1; });
    qty.addEventListener('change', function () { qty.value = Math.max(1, parseInt(qty.value, 10) || 1); });

    /* add / buy now */
    function lineItem() { return [{ id: parseInt(idInput.value, 10), quantity: Math.max(1, parseInt(qty.value, 10) || 1) }]; }
    form.addEventListener('submit', function (e) {
      e.preventDefault();
      if (addBtn.disabled) return;
      setMsg('');
      addBtn.disabled = true;
      addItems(lineItem()).then(function () {
        addLabel.textContent = 'ADDED ✓';
        setMsg('Added to your bag.');
        setTimeout(function () { addBtn.disabled = false; addLabel.textContent = 'ADD TO BAG'; }, 1600);
      }).catch(function (err) {
        addBtn.disabled = false; setMsg(err.message, true);
      });
    });
    buyBtn.addEventListener('click', function () {
      if (buyBtn.disabled) return;
      buyBtn.disabled = true; setMsg('');
      addItems(lineItem()).then(function () { window.location.href = '/checkout'; })
        .catch(function (err) { buyBtn.disabled = false; setMsg(err.message, true); });
    });

    /* gallery */
    var thumbs = $$('.gthumb', root);
    var main = $('[data-main-image]', root);
    thumbs.forEach(function (t) {
      t.addEventListener('click', function () {
        thumbs.forEach(function (x) { x.classList.remove('is-active'); });
        t.classList.add('is-active');
        if (main && main.tagName === 'IMG' && t.getAttribute('data-full')) main.src = t.getAttribute('data-full');
      });
    });
    var zoom = $('[data-zoom]', root);
    if (zoom && window.matchMedia('(hover:hover)').matches) {
      zoom.addEventListener('mouseenter', function () { zoom.classList.add('is-zoomed'); });
      zoom.addEventListener('mouseleave', function () { zoom.classList.remove('is-zoomed'); });
      zoom.addEventListener('mousemove', function (e) {
        var r = zoom.getBoundingClientRect();
        zoom.style.setProperty('--zx', ((e.clientX - r.left) / r.width * 100) + '%');
        zoom.style.setProperty('--zy', ((e.clientY - r.top) / r.height * 100) + '%');
      });
    }

    /* pincode */
    var pf = $('[data-pincode-form]', root);
    if (pf) pf.addEventListener('submit', function (e) {
      e.preventDefault();
      var pin = $('[data-pincode]', root).value.trim();
      var note = $('[data-delivery-note] span', root);
      if (!/^[1-9][0-9]{5}$/.test(pin)) { note.textContent = 'Please enter a valid 6-digit pincode.'; return; }
      var d = new Date(Date.now() + 3 * 864e5);
      var day = d.toLocaleDateString('en-IN', { weekday: 'long' });
      note.textContent = 'Delivery to ' + pin + ' by ' + day + ', 2-4 business days | Cash on Delivery available';
    });
  }

  /* ----------------------------------------------------------- bundle add */
  function initBundle() {
    $$('[data-bundle-add]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var ids = btn.getAttribute('data-variant-ids').split(',').filter(Boolean);
        var msg = $('[data-bundle-msg]');
        btn.disabled = true;
        addItems(ids.map(function (id) { return { id: parseInt(id, 10), quantity: 1 }; })).then(function () {
          if (msg) { msg.hidden = false; msg.classList.remove('is-error'); msg.textContent = 'Bundle added to your bag.'; }
          btn.disabled = false;
        }).catch(function (err) {
          if (msg) { msg.hidden = false; msg.classList.add('is-error'); msg.textContent = err.message; }
          btn.disabled = false;
        });
      });
    });
  }

  /* -------------------------------------------------------- review tag chips */
  function initReviewTags() {
    $$('.rtags').forEach(function (ul) {
      ul.addEventListener('click', function (e) {
        var b = e.target.closest('.rtag'); if (!b) return;
        $$('.rtag', ul).forEach(function (x) { x.classList.toggle('is-active', x === b); });
      });
    });
  }

  document.addEventListener('DOMContentLoaded', function () {
    wlRender();
    var c = $('[data-collection]'); if (c) initCollection(c);
    var f = $('[data-featured]'); if (f) initFeatured(f);
    var p = $('[data-product-section]'); if (p) initProduct(p);
    initBundle(); initReviewTags();
  });
})();
