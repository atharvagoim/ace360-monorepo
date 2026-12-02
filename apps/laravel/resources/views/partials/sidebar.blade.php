@php
$nav = [
 ['Dashboard', 'dashboard', '#'],
 ['Product Management', 'box', route('products.index')],
 ['Store Management', 'store', '#'],
 ['Orders', 'cart', '#'],
 ['Vendor Management', 'users', '#'],
 ['Promotions', 'tag', '#'],
 ['Marketing Management', 'megaphone', '#'],
 ['POS', 'pos', '#'],
];
@endphp
<aside class="sidebar">
    <div class="brand">
        <div class="brand-logo">A3</div>
        <div>
            <div class="brand-name">Ace360degree</div>
            <div class="brand-sub">ENTERPRISE SUITE</div>
        </div>
    </div>
    <nav class="nav">
        @foreach ($nav as [$label, $icon, $href])
            <a href="{{ $href }}" class="nav-item {{ $label === 'Product Management' ? 'active' : '' }}">
                <x-icon :name="$icon" :size="16" /><span>{{ $label }}</span>
            </a>
        @endforeach
    </nav>
    <div class="side-foot">
        <div class="status-row">
            <span class="status-ic"><x-icon name="check-circle" :size="16" /></span>
            <div><div class="status-t">System Status</div><div class="status-s">All APIs Operational</div></div>
        </div>
        <a href="#" class="logout"><x-icon name="logout" :size="16" /><span>Logout</span></a>
    </div>
</aside>
