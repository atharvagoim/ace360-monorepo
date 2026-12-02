<div class="overlay" id="modal-add" aria-hidden="true">
  <div class="modal modal-md" role="dialog" aria-modal="true" aria-labelledby="add-title">
    <form method="POST" action="{{ route('products.store') }}">
      @csrf
      <div class="m-head m-head-add">
        <div>
          <h2 id="add-title">Add New Product <span class="tag-draft">Draft v1.0</span></h2>
          <p>Fill in the product details below. Starred fields (*) are mandatory for MySQL catalog sync.</p>
        </div>
        <button type="button" class="m-x" data-close aria-label="Close"><x-icon name="x" :size="16" /></button>
      </div>
      <div class="m-body">
        <label class="lbl">Product Name <em>*</em></label>
        <input class="field" name="name" value="Wireless Noise-Cancelling Headphones" required>

        <div class="grid2">
          <div>
            <label class="lbl">SKU (Stock Keeping Unit) <em>*</em></label>
            <div class="sku-row">
              <input class="field" name="sku" id="add-sku" value="ELE-HPH-2024" required>
              <button type="button" class="btn btn-secondary btn-gen" id="gen-sku"><x-icon name="refresh" :size="13" /> Generate</button>
            </div>
            <div class="hint">Unique alphanumeric identifier used across warehouses.</div>
          </div>
          <div>
            <label class="lbl">Category <em>*</em></label>
            <select class="field" name="category">
              @foreach (['Electronics & Audio', 'Apparel', 'Electronics', 'Home & Living', 'Accessories'] as $c)<option>{{ $c }}</option>@endforeach
            </select>
            <div class="hint">Classifies tax rates and marketplace grouping.</div>
          </div>
        </div>

        <div class="grid2">
          <div><label class="lbl">Regular Price ($) <em>*</em></label>
            <div class="money"><span>$</span><input class="field" name="regular_price" type="number" step="0.01" value="199.99" required></div></div>
          <div><label class="lbl">Sale Price ($) <small>(Optional)</small></label>
            <div class="money"><span>$</span><input class="field" name="sale_price" type="number" step="0.01" value="149.99"></div></div>
        </div>

        <div class="grid2">
          <div><label class="lbl">Stock Quantity <em>*</em></label><input class="field" name="stock" type="number" value="150" required></div>
          <div><label class="lbl">Low Stock Threshold <small>(Alert Limit)</small></label><input class="field" name="low_stock_threshold" type="number" value="15" required></div>
        </div>

        <label class="lbl">Product Publication Status <em>*</em></label>
        <div class="radios">
          <label class="radio on"><input type="radio" name="status" value="active" checked><span class="r"></span><div><b class="g">● Active</b><small>Visible in storefront &amp; POS</small></div></label>
          <label class="radio"><input type="radio" name="status" value="draft"><span class="r"></span><div><b>● Draft</b><small>Hidden from customer views</small></div></label>
          <label class="radio"><input type="radio" name="status" value="inactive"><span class="r"></span><div><b><span class="rd">●</span> Inactive</b><small>Archived SKU record</small></div></label>
        </div>

        <div class="lbl-row"><label class="lbl">Description / Short Summary</label><span class="hint-r">&lt;&gt; Markdown &amp; HTML Supported</span></div>
        <div class="editor">
          <div class="ed-tools"><x-icon name="bold" :size="12" /><x-icon name="italic" :size="12" /><x-icon name="list" :size="12" /><x-icon name="link" :size="12" /><x-icon name="image" :size="12" /><span id="desc-count">184 / 2000 chars</span></div>
          <textarea name="description" id="add-desc" maxlength="2000" rows="3">High-fidelity 40mm drivers deliver deep acoustic clarity and active 35dB hybrid noise cancellation with 40-hour continuous battery lifespan.</textarea>
        </div>

        <label class="lbl">Product Image Upload Area</label>
        <div class="upload-row">
          <label class="drop"><x-icon name="upload" :size="20" /><div><b>Drag &amp; drop product thumbnail or <u>browse file</u></b></div><small>High resolution square or 4:3 ratio recommended</small><input type="file" accept="image/*" hidden></label>
          <div class="preview"><span class="preview-x"><x-icon name="x" :size="10" /></span><span class="preview-img"><x-icon name="image" :size="28" /></span></div>
        </div>
      </div>
      <div class="m-foot">
        <span class="autosave"><x-icon name="check-circle" :size="13" /> Auto-saved to local memory</span>
        <span class="m-actions">
          <button type="button" class="btn btn-secondary" data-close>Cancel</button>
          <button type="submit" name="status" value="draft" class="btn btn-secondary">Save as Draft</button>
          <button type="submit" class="btn btn-primary"><x-icon name="upload" :size="13" /> Save &amp; Publish Product</button>
        </span>
      </div>
    </form>
  </div>
</div>
