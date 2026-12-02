@extends('layouts.app')
@section('title', 'Product List · Ace360degree')

@section('content')
@php
$thumb = ['Apparel' => '#e5e7eb', 'Electronics' => '#d1d5db', 'Home & Living' => '#e7e2da'];
@endphp

<section class="stats">
    <div class="stat">
        <div><div class="stat-l">TOTAL PRODUCTS</div><div class="stat-v">1,482</div>
            <div class="stat-s up"><x-icon name="trend" :size="11" /> +3.2% from last month</div></div>
        <span class="stat-ic blue"><x-icon name="box" :size="18" /></span>
    </div>
    <div class="stat">
        <div><div class="stat-l">ACTIVE PRODUCTS</div><div class="stat-v">1,390</div>
            <div class="stat-s green"><i class="dotg"></i> 93.8% listing coverage</div></div>
        <span class="stat-ic green"><x-icon name="check-circle" :size="18" /></span>
    </div>
    <div class="stat">
        <div><div class="stat-l">LOW STOCK ALERT</div><div class="stat-v">18</div>
            <div class="stat-s red"><x-icon name="warning" :size="11" /> Needs urgent restock</div></div>
        <span class="stat-ic red"><x-icon name="cart-down" :size="18" /></span>
    </div>
    <div class="stat">
        <div><div class="stat-l">OUT OF STOCK</div><div class="stat-v">4</div>
            <div class="stat-s">Hidden from storefront</div></div>
        <span class="stat-ic blue"><x-icon name="cart" :size="18" /></span>
    </div>
</section>

<section class="card table-card">
    <form class="toolbar" method="GET" action="{{ route('products.index') }}">
        <input class="field tb-filter" type="text" name="q" value="{{ request('q') }}" placeholder="Filter by SKU or title...">
        <select class="field tb-sel" name="category" onchange="this.form.submit()">
            <option value="">All Categories</option>
            @foreach (['Apparel', 'Electronics', 'Home & Living', 'Accessories'] as $c)
                <option @selected(request('category') === $c)>{{ $c }}</option>
            @endforeach
        </select>
        <select class="field tb-sel" name="status" onchange="this.form.submit()">
            <option value="">All Status</option>
            @foreach (['active' => 'Active', 'draft' => 'Draft', 'inactive' => 'Inactive'] as $k => $v)
                <option value="{{ $k }}" @selected(request('status') === $k)>{{ $v }}</option>
            @endforeach
        </select>
        <select class="field tb-sel tb-sort" aria-label="Sort"><option>Sort by: Latest</option><option>Sort by: Price</option><option>Sort by: Stock</option></select>
        <span class="tb-spacer"></span>
        <select class="field tb-bulk" id="bulk" aria-label="Bulk actions"><option>Bulk Actions</option><option>Set Active</option><option>Set Inactive</option><option>Delete Selected</option></select>
        <button type="button" class="btn btn-primary" data-open="modal-add"><x-icon name="plus" :size="12" /> Add Product</button>
    </form>

    <table class="tbl">
        <thead>
            <tr>
                <th class="c-chk"><input type="checkbox" id="check-all" aria-label="Select all"></th>
                <th class="c-thumb">THUMBNAIL</th>
                <th>PRODUCT NAME &amp; SKU</th>
                <th>CATEGORY</th>
                <th>PRICE</th>
                <th>INVENTORY / STOCK</th>
                <th>STATUS</th>
                <th class="c-act">ACTIONS</th>
            </tr>
        </thead>
        <tbody>
        @forelse ($products as $p)
            @php
              $low = $p->isLow();
              $payload = $p->only(['id','name','sku','category','regular_price','sale_price','stock','low_stock_threshold','status','description']);
              $payload['updated'] = $p->updated_at->diffForHumans();
            @endphp
            <tr class="{{ $loop->first && !request()->query() ? 'row-selected' : '' }}">
                <td class="c-chk"><input type="checkbox" class="row-check" @checked($loop->first && !request()->query())></td>
                <td><span class="thumb" style="background: {{ $thumb[$p->category] ?? '#e5e7eb' }}"><x-icon :name="match($p->category){'Apparel'=>'tag','Electronics'=>'pos', default=>'box'}" :size="16" /></span></td>
                <td><div class="p-name">{{ $p->name }}</div><div class="p-sku">SKU: {{ $p->sku }}</div></td>
                <td><span class="chip">{{ $p->category }}</span></td>
                <td class="p-price">${{ number_format($p->regular_price, 2) }}</td>
                <td>
                    <div class="stock-t {{ $low ? 'low' : '' }}">{{ $p->stock }} {{ $p->stock === 0 ? 'in stock' : 'in stock' }}</div>
                    <div class="bar"><i class="{{ $low ? 'low' : '' }}" style="width: {{ $p->stockPercent() }}%"></i></div>
                </td>
                <td>@switch($p->status)
                    @case('active') <span class="pill pill-active"><i></i>Active</span> @break
                    @case('draft') <span class="pill pill-draft"><i></i>Draft</span> @break
                    @default <span class="pill pill-inactive"><i></i>Inactive</span>
                @endswitch</td>
                <td class="c-act">
                    <button type="button" class="act" aria-label="View"><x-icon name="eye" :size="15" /></button>
                    <button type="button" class="act" aria-label="Edit" data-edit='@json($payload)'><x-icon name="edit" :size="14" /></button>
                    <button type="button" class="act" aria-label="Delete" data-delete='@json($payload)'><x-icon name="trash" :size="14" /></button>
                </td>
            </tr>
        @empty
            <tr><td colspan="8" class="empty">No products match your filters. Clear the search or add a product.</td></tr>
        @endforelse
        </tbody>
    </table>

    <div class="tbl-foot">
        <div class="foot-l">Showing <b>1</b> to <b>{{ $products->count() }}</b> of <b>28</b> products
            <span class="rpp">ROWS PER PAGE:</span><span class="rpp-box">10</span></div>
        <div class="pager">
            <button class="pg pg-txt" disabled>Previous</button>
            <button class="pg on">1</button><button class="pg">2</button><button class="pg">3</button>
            <span class="pg-dots">...</span><button class="pg">6</button>
            <button class="pg pg-txt">Next</button>
        </div>
    </div>
</section>

<section class="widgets">
    <div class="card widget">
        <div class="w-head"><h3>Critical Stock Replenishment</h3><span class="badge-red">Action Required</span></div>
        <p class="w-sub">2 SKUs have hit safety buffers and require purchase order dispatch to primary vendors.</p>
        <div class="restock">
            <div class="rs-ic red"><x-icon name="alert" :size="16" /></div>
            <div class="rs-t"><b>Ergonomic Wireless Mouse</b><span>ELE-MOU-019 • Lead Time: 3 days</span></div>
            <button class="btn-reorder">Reorder<br>50</button>
        </div>
        <div class="restock">
            <div class="rs-ic"><x-icon name="box" :size="16" /></div>
            <div class="rs-t"><b>Matte Ceramic Coffee Mug</b><span>HOM-MUG-104 • Lead Time: 7 days</span></div>
            <button class="btn-reorder">Reorder<br>100</button>
        </div>
        <a href="#" class="w-link">View supplier order pipeline <x-icon name="chevron-right" :size="11" /></a>
    </div>

    <div class="card widget">
        <div class="w-head"><h3>Catalog SKU Breakdown</h3><span class="w-total">Total: 1,482</span></div>
        @foreach ([['Apparel', '642 SKUs (43.3%)', 43.3], ['Electronics', '418 SKUs (28.2%)', 28.2], ['Home & Living', '294 SKUs (19.8%)', 19.8], ['Accessories', '128 SKUs (8.7%)', 8.7]] as [$n, $v, $w])
            <div class="brk">
                <div class="brk-r"><span>{{ $n }}</span><span>{{ $v }}</span></div>
                <div class="bar bar-b"><i style="width: {{ $w }}%"></i></div>
            </div>
        @endforeach
        <div class="w-live">Synchronized with MySQL replica db <span class="live"><i></i>Live</span></div>
    </div>

    <div class="card widget">
        <div class="w-head"><h3>Store Channel Sync</h3><span class="badge-green">All Active</span></div>
        <div class="ch"><span class="ch-ic"><x-icon name="shop" :size="14" /></span><div class="ch-t"><b>Shopify Flagship</b><span>Last ping: 2 mins ago</span></div><span class="sync">100% Synced</span></div>
        <div class="ch"><span class="ch-ic"><x-icon name="store" :size="14" /></span><div class="ch-t"><b>Amazon Marketplace</b><span>Last ping: 5 mins ago</span></div><span class="sync">100% Synced</span></div>
        <div class="ch"><span class="ch-ic"><x-icon name="pos" :size="14" /></span><div class="ch-t"><b>POS Terminal Hub (Austin)</b><span>Last ping: Just now</span></div><span class="online">Online</span></div>
        <button class="btn btn-secondary full"><x-icon name="sync" :size="13" /> Trigger Full Sync</button>
    </div>
</section>
@endsection

@push('modals')
    @include('products.partials.modal-add')
    @include('products.partials.modal-edit')
    @include('products.partials.modal-delete')
@endpush
