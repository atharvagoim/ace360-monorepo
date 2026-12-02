<div class="overlay" id="modal-delete" aria-hidden="true">
  <div class="modal modal-sm" role="alertdialog" aria-modal="true" aria-labelledby="del-title">
    <form method="POST" id="delete-form" action="">
      @csrf @method('DELETE')
      <div class="m-head m-head-del">
        <span class="destr"><x-icon name="warning" :size="12" /> DESTRUCTIVE ACTION</span>
        <button type="button" class="m-x" data-close aria-label="Close"><x-icon name="x" :size="14" /></button>
      </div>
      <div class="del-body">
        <span class="del-ic"><x-icon name="trash" :size="16" /></span>
        <div>
          <h2 id="del-title">Delete '<span id="d-title">Ergonomic Wireless Mouse</span>'?</h2>
          <p>Are you sure you want to delete this product? <b>SKU: <span id="d-sku">ELE-MOU-019</span></b>. This action will permanently remove the item from your MySQL database catalog and cancel any pending store links. This action cannot be undone.</p>
        </div>
      </div>
      <div class="del-card">
        <span class="del-thumb"><x-icon name="pos" :size="18" /></span>
        <div class="del-info"><b id="d-name">Ergonomic Wireless Mouse</b>
          <span>Category: <b id="d-cat">Electronics</b> • Current Stock: <b class="rd" id="d-stock">19 units</b></span>
          <span>Database ID: <b id="d-id">#68920-MYSQL</b></span></div>
        <div class="del-price" id="d-price">$39.99</div>
      </div>
      <label class="del-confirm"><input type="checkbox" id="d-check"><div><b>I understand that this action is irreversible.</b><small>Catalog sync across Amazon, Shopify, and in-store POS will be stopped immediately.</small></div></label>
      <div class="m-foot del-foot">
        <span class="role"><x-icon name="lock" :size="11" /> Requires Merchandiser Admin Role</span>
        <span class="m-actions">
          <button type="button" class="btn btn-secondary" data-close>Cancel</button>
          <button type="submit" class="btn btn-danger" id="d-submit" disabled><x-icon name="trash" :size="12" /> Yes, Delete Product</button>
        </span>
      </div>
    </form>
  </div>
</div>
