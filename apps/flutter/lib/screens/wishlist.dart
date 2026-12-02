import 'package:flutter/material.dart';
import '../data.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final items = app.forceEmptyPreview ? <Product>[] : app.wishlist.map(productById).toList();
    final total = items.fold<int>(0, (a, p) => a + p.wishPrice);
    return SafeArea(
      bottom: false,
      child: Column(children: [
        TopBar(
          leading: IconTap(Icons.menu, onTap: () => app.scaffoldKey.currentState?.openDrawer()),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            IconTap(Icons.share_outlined, size: 22, onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Wishlist link copied')));
            }),
            const SizedBox(width: 6),
            BagIcon(dot: app.cartCount > 0, onTap: () => app.setTab(3)),
          ]),
        ),
        Expanded(
          child: ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 28), children: [
            Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Text('My Wishlist', style: serif(30, w: 600)),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: C.surface2, borderRadius: BorderRadius.circular(16)),
                child: Text('${items.length} Saved Items', style: sans(12.5, w: 500, color: C.ink.withValues(alpha: 0.85))),
              ),
              const Spacer(),
              if (items.isNotEmpty)
                GestureDetector(
                  onTap: app.clearWishlist,
                  child: Text('Clear All', style: sans(15, w: 600, color: C.rust)),
                ),
            ]),
            const SizedBox(height: 6),
            Text('Bespoke tactile seating reserved for your space', style: sans(15, color: C.muted)),
            const SizedBox(height: 18),
            if (items.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
                decoration: cardBox(radius: 24),
                child: Row(children: [
                  Container(width: 44, height: 44, decoration: const BoxDecoration(color: C.surface2, shape: BoxShape.circle), child: const Icon(Icons.shopping_basket_outlined, size: 22, color: C.muted)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Complete the Set', style: sans(16, w: 600)),
                      Text('Total value: ${inr(total)}', style: sans(14, color: C.muted)),
                    ]),
                  ),
                  BlackButton('Move All to Cart', height: 48, fontSize: 15, trailing: Icons.arrow_forward, padding: const EdgeInsets.symmetric(horizontal: 16), onTap: () {
                    app.moveAllToCart();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: const Text('All items moved to your cart'),
                      action: SnackBarAction(label: 'View Cart', textColor: Colors.white, onPressed: () => app.setTab(3)),
                    ));
                  }),
                ]),
              ),
              const SizedBox(height: 18),
              for (final p in items) ...[
                _WishCard(p),
                const SizedBox(height: 16),
              ],
            ],
            const SizedBox(height: 14),
            Row(children: [
              const Icon(Icons.explore_outlined, size: 20, color: C.rust),
              const SizedBox(width: 10),
              Expanded(child: Text('CURATED DISCOVERY', style: sans(13.5, w: 600, ls: 0.8), maxLines: 1, overflow: TextOverflow.ellipsis)),
              GestureDetector(
                onTap: app.toggleEmptyPreview,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(color: C.surface2, borderRadius: BorderRadius.circular(8)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(app.forceEmptyPreview ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 16, color: C.muted),
                    const SizedBox(width: 6),
                    Text('Toggle Empty State View', style: sans(11.5, color: C.muted)),
                  ]),
                ),
              ),
            ]),
            const SizedBox(height: 14),
            _Discovery(),
          ]),
        ),
      ]),
    );
  }
}

class _WishCard extends StatelessWidget {
  final Product p;
  const _WishCard(this.p);
  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final inStock = p.wishTag == 'IN STOCK';
    return GestureDetector(
      onTap: () => openProduct(context, p),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: cardBox(radius: 28),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
            width: 112,
            height: 112,
            child: Stack(children: [
              Positioned.fill(child: Photo(p.wishImage, radius: 22)),
              Positioned(
                left: 6,
                top: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: inStock ? const Color(0xFF0E2A1A) : Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(10)),
                  child: Text(p.wishTag, style: sans(11, w: 600, color: inStock ? const Color(0xFFD1F0DA) : C.ink)),
                ),
              ),
            ]),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Text(p.name, style: serif(p.name.length > 18 ? 21 : 23, w: 600, h: 1.15))),
                GestureDetector(
                  onTap: () => app.toggleWish(p.id),
                  child: Padding(padding: const EdgeInsets.fromLTRB(8, 2, 2, 8), child: Icon(Icons.delete_outline, size: 20, color: C.muted.withValues(alpha: 0.6))),
                ),
              ]),
              const SizedBox(height: 4),
              Text(p.wishSub, style: sans(14.5, color: C.muted)),
              const SizedBox(height: 6),
              Row(children: [
                Container(width: 13, height: 13, decoration: BoxDecoration(color: Color(p.wishFabricColor), shape: BoxShape.circle, border: Border.all(color: Colors.black12))),
                const SizedBox(width: 8),
                Text(p.wishFabric, style: sans(14.5, w: 500, color: C.ink.withValues(alpha: 0.85))),
              ]),
              const SizedBox(height: 8),
              const Divider(color: C.border, height: 1),
              const SizedBox(height: 10),
              Row(children: [
                Flexible(child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text(inr(p.wishPrice), style: sans(22, w: 700)))),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    app.moveToCart(p.id);
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('${p.name} moved to cart'),
                      action: SnackBarAction(label: 'View Cart', textColor: Colors.white, onPressed: () => app.setTab(3)),
                    ));
                  },
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(color: C.ink, borderRadius: BorderRadius.circular(24)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.shopping_bag, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      Text('Move to\nCart', textAlign: TextAlign.center, style: sans(14.5, w: 600, color: Colors.white, h: 1.1)),
                    ]),
                  ),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _Discovery extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final app = context.app;
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
      decoration: BoxDecoration(color: const Color(0xFFEAE7E1), borderRadius: BorderRadius.circular(30), border: Border.all(color: C.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Chip2('Autumn Atelier 2025', bg: Color(0xFFFBDCCB), fg: C.ink, size: 12.5),
              const SizedBox(height: 16),
              Text('When your wishlist is empty, discover our new arrivals', style: serif(24, w: 500, h: 1.3)),
            ]),
          ),
          const SizedBox(width: 14),
          Photo('assets/images/kanso_sand.jpg', radius: 14, width: 82, height: 82),
        ]),
        const SizedBox(height: 12),
        Text('Explore hand-stitched curved silhouettes and rich Japanese cedar framework tailored for mindful living.', style: sans(15.5, color: C.muted, h: 1.45)),
        const SizedBox(height: 18),
        const Divider(color: C.border, height: 1),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: Text('12 New Artisanal Releases', style: sans(13, color: C.muted))),
          GestureDetector(
            onTap: () {
              app.setCategory('Sofas');
              app.setTab(1);
            },
            child: Row(children: [
              Text('Explore Gallery', style: sans(16, w: 600)),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, size: 20),
            ]),
          ),
        ]),
      ]),
    );
  }
}
