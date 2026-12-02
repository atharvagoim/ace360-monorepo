@if (session('toast'))
    @php [$t, $s] = session('toast'); @endphp
    <div class="toast" id="toast" role="status">
        <span class="toast-ic"><x-icon name="check-circle" :size="18" /></span>
        <div class="toast-b"><div class="toast-t">{{ $t }}</div><div class="toast-s">{{ $s }}</div></div>
        <button type="button" class="toast-x" data-close-toast aria-label="Dismiss"><x-icon name="x" :size="12" /></button>
    </div>
@endif
