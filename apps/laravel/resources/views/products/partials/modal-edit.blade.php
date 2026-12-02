<div class="overlay" id="modal-edit" aria-hidden="true">
  <div class="modal modal-lg" role="dialog" aria-modal="true" aria-labelledby="edit-title">
    <form method="POST" id="edit-form" action="">
      @csrf @method('PUT')
      <div class="m-head">
        <div>
          <h2 id="edit-title">Edit Product: <span id="e-title">Classic Cotton T-Shirt</span> <span class="tag-live"><i></i>Live Product</span></h2>
          <p class="meta"><span class="idtag" id="e-id">ID: #PRD-001</span> <x-icon name="clock" :size="11" /> <span id="e-mod">Last modified 2 hours ago by Alex</span></p>
        </div>
        <button type="button" class="m-x" data-close aria-label="Close"><x-icon name="x" :size="18" /></button>
      </div>
      <div class="m-body">
        <div class="grid2 g-top">
          <div><div class="lbl-row"><label class="lbl">Product Title <em>*</em></label><span class="hint-r">Visible on multi-store catalog</span></div>
            <input class="field" name="name" id="e-name" required></div>
          <div><div class="lbl-row"><label class="lbl">SKU Identifier <em>*</em></label><x-icon name="lock" :size="11" /></div>
            <div class="sku-row"><input class="field locked" name="sku" id="e-sku" required><button type="button" class="copy" id="e-copy" aria-label="Copy SKU"><x-icon name="copy" :size="13" /></button></div></div>
        </div>
        <div class="grid2">
          <div><label class="lbl">Category</label>
            <select class="field" name="category" id="e-cat">@foreach (['Apparel', 'Electronics', 'Home & Living', 'Accessories'] as $c)<option>{{ $c }}</option>@endforeach</select></div>
          <div><label class="lbl">Catalog Publishing Status</label>
            <div class="toggle-box"><span><i class="dotg"></i> <span id="e-stat-t">Active (Visible in Storefronts)</span></span>
              <label class="switch"><input type="checkbox" id="e-toggle" checked><i></i></label></div>
            <input type="hidden" name="status" id="e-status" value="active"></div>
        </div>
        <div class="grid2">
          <div class="panel grid2 pn">
            <div><label class="lbl s">REGULAR PRICE ($) *</label><div class="money in"><span>$</span><input class="field r" name="regular_price" id="e-reg" type="number" step="0.01" required></div></div>
            <div><label class="lbl s">SALE PRICE ($)</label><div class="money in"><span>$</span><input class="field r gn" name="sale_price" id="e-sale" type="number" step="0.01"></div></div>
          </div>
          <div class="panel grid2 pn">
            <div><label class="lbl s">AVAILABLE UNITS</label><input class="field r" name="stock" id="e-stock" type="number" required></div>
            <div><label class="lbl s">LOW ALERT MIN</label><input class="field r rd" name="low_stock_threshold" id="e-low" type="number" required></div>
          </div>
        </div>
        <div class="lbl-row"><label class="lbl">Product Narrative Description</label><span class="hint-r">Markdown &amp; plain text supported</span></div>
        <textarea class="field area" name="description" id="e-desc" rows="3"></textarea>

        <div class="lbl-row"><label class="lbl">Product Media &amp; Gallery <span class="chip-n">3 of 8 uploaded</span></label><span class="hint-r">Recommended: WebP or PNG, min 1200×1200px</span></div>
        <div class="gallery">
          <div class="g-item primary"><span class="g-tag">PRIMARY</span><span class="g-img" style="background:#2a2a2a"></span></div>
          <div class="g-item"><span class="g-img" style="background:#c9c9cb"></span><span class="g-cap">Heather Gray</span></div>
          <div class="g-item"><span class="g-img" style="background:#1d3a66"></span><span class="g-cap">Deep Navy</span></div>
          <div class="g-item add"><x-icon name="upload" :size="18" /><b>Add Variant</b><small>Drag or click</small></div>
          <div class="g-item slot"><x-icon name="image" :size="14" /><small>Slot 5</small></div>
        </div>
      </div>
      <div class="m-foot m-foot-edit">
        <button type="button" class="del-sku" id="e-del"><x-icon name="trash" :size="13" /> Delete SKU</button>
        <span class="m-actions">
          <button type="button" class="btn btn-secondary" data-close>Cancel</button>
          <button type="submit" class="btn btn-primary"><x-icon name="check-circle" :size="13" /> Update Product Changes</button>
        </span>
      </div>
    </form>
  </div>
</div>
