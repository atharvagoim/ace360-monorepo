<header class="topbar">
    <div class="tb-left">
        <div class="crumbs">
            <span class="crumb">Products</span><span class="crumb-sep">/</span>
            <h1 class="crumb-cur">Product List</h1>
        </div>
        <form class="tb-search" method="GET" action="{{ route('products.index') }}">
            <x-icon name="search" :size="14" />
            <input type="text" name="q" value="{{ request('q') }}" placeholder="Search products or SKU...">
        </form>
    </div>
    <div class="tb-right">
        <button type="button" class="btn btn-secondary"><x-icon name="download" :size="13" /> Export</button>
        <button type="button" class="btn btn-primary" data-open="modal-add"><x-icon name="plus" :size="12" /> Add Product</button>
        <span class="tb-div"></span>
        <button type="button" class="icon-btn" aria-label="Notifications"><x-icon name="bell" :size="16" /><i class="dot"></i></button>
        <button type="button" class="icon-btn" aria-label="Help"><x-icon name="help" :size="17" /></button>
        <button type="button" class="icon-btn" aria-label="Apps"><x-icon name="apps" :size="17" /></button>
        <div class="admin">
            <span class="avatar">AU</span>
            <div><div class="admin-n">Alex</div><div class="admin-r">Admin</div></div>
        </div>
    </div>
</header>
