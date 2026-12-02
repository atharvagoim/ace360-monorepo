import 'package:flutter/material.dart';
import '../data.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';

class ProductDetailPage extends StatefulWidget {
  final Product p;
  const ProductDetailPage(this.p, {super.key});
  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int color = 0, fabric = 0, config = 0, qty = 1, page = 0;
  final pager = PageController();

  @override
  void initState() {
    super.initState();
    config = widget.p.defaultConfig;
  }

  @override
  void dispose() {
    pager.dispose();
    super.dispose();
  }

  Product get p => widget.p;
  // price for the default config of each product is its base + config delta (e.g. Luna 3 Seater = 42,999 + 5,500)
  int get price => p.base + p.configs[config].delta + fabricOpts[fabric].delta;

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final total = price * qty;
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        bottom: false,
        child: Column(children: [
          Container(
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              IconTap(Icons.arrow_back, onTap: () => Navigator.pop(context)),
              const Spacer(),
              const Logo(),
              const Spacer(),
              IconTap(Icons.share_outlined, size: 22, onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Product link copied')));
              }),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () => app.toggleWish(p.id),
                child: Icon(app.isWished(p.id) ? Icons.favorite : Icons.favorite_border, size: 26, color: app.isWished(p.id) ? C.rust : C.ink),
              ),
            ]),
          ),
          Expanded(
            child: ListView(padding: const EdgeInsets.fromLTRB(20, 4, 20, 24), children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: SizedBox(
                  height: 260,
                  child: Stack(children: [
                    PageView.builder(
                      controller: pager,
                      itemCount: p.gallery.length,
                      onPageChanged: (i) => setState(() => page = i),
                      itemBuilder: (_, i) => Image.asset(p.gallery[i], fit: BoxFit.cover, width: double.infinity),
                    ),
                    Positioned(
                      left: 14,
                      bottom: 14,
                      child: GestureDetector(
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('3D Studio preview is coming soon'))),
                        child: _glass(Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.view_in_ar_outlined, size: 16, color: C.rust),
                          const SizedBox(width: 6),
                          Text('3D STUDIO', style: sans(12.5, w: 600, ls: 0.8)),
                        ])),
                      ),
                    ),
                    Positioned(
                      right: 14,
                      bottom: 14,
                      child: _glass(Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.photo_camera_outlined, size: 15),
                        const SizedBox(width: 6),
                        Text('${page + 1} / ${p.gallery.length}', style: sans(12.5, w: 600)),
                      ])),
                    ),
                  ]),
                ),
              ),
              const SizedBox(height: 12),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (var i = 0; i < p.gallery.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == page ? 32 : 8,
                    height: 8,
                    decoration: BoxDecoration(color: i == page ? C.ink : const Color(0xFFCFCAC2), borderRadius: BorderRadius.circular(4)),
                  ),
              ]),
              const SizedBox(height: 18),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: C.surface2, borderRadius: BorderRadius.circular(8)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.star, size: 14, color: C.rust),
                    const SizedBox(width: 4),
                    Text('${p.rating.toStringAsFixed(1)} (${p.reviews + 14} reviews)', style: sans(13, w: 600)),
                  ]),
                ),
                Row(children: [
                  Container(width: 7, height: 7, decoration: const BoxDecoration(color: C.green, shape: BoxShape.circle)),
                  const SizedBox(width: 6),
                  Text('In Stock • Ships in 5–7 days', style: sans(13, w: 500, color: C.muted)),
                ]),
              ]),
              const SizedBox(height: 14),
              Text(p.detailTitle, style: serif(31, w: 600)),
              const SizedBox(height: 4),
              Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Text(inr(price), style: sans(26, w: 700)),
                const SizedBox(width: 10),
                Text(inr(price + p.markup), style: sans(15, color: C.muted, deco: TextDecoration.lineThrough)),
                const SizedBox(width: 8),
                const Chip2('Configured', size: 12.5),
              ]),
              const SizedBox(height: 14),
              Text(p.description, style: sans(17, color: C.ink.withValues(alpha: 0.8), h: 1.5)),
              const SizedBox(height: 22),
              const Divider(color: C.border, height: 1),
              const SizedBox(height: 26),
              _heading('Color Palette', colorOpts[color].name, rust: true),
              const SizedBox(height: 14),
              Row(children: [
                for (var i = 0; i < colorOpts.length; i++)
                  Padding(padding: const EdgeInsets.only(right: 10), child: Swatch(colorOpts[i].rgb, selected: color == i, size: 52, onTap: () => setState(() => color = i))),
              ]),
              const SizedBox(height: 24),
              _heading('Material Fabric', 'Belgian Textured'),
              const SizedBox(height: 14),
              Row(children: [
                for (var i = 0; i < fabricOpts.length; i++) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(child: _fabricCard(i)),
                ],
              ]),
              const SizedBox(height: 26),
              _heading('Configuration & Scale', 'Modular System'),
              const SizedBox(height: 14),
              _configBar(),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.fromLTRB(22, 14, 14, 14),
                decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: C.border)),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Quantity', style: sans(17, w: 500)),
                      Text('Custom build-to-order units', style: sans(14.5, color: C.muted)),
                    ]),
                  ),
                  QtyStepper(qty: qty, big: true, onChanged: (q) => setState(() => qty = q.clamp(1, 10))),
                ]),
              ),
              const SizedBox(height: 18),
              _expand(Icons.architecture, 'Dimensions & Specifications',
                  'Width 218 cm • Depth 98 cm • Height 74 cm\nSeat height 44 cm • Solid teak frame, high-resilience foam with feather-wrapped cushions.'),
              const SizedBox(height: 12),
              _expand(Icons.cleaning_services_outlined, 'Care & Maintenance',
                  'Vacuum gently weekly. Blot spills with a clean, dry cloth. Professional upholstery cleaning recommended once a year. Keep out of prolonged direct sunlight.'),
              const SizedBox(height: 30),
              Row(children: [
                Expanded(child: _trust(Icons.verified_outlined, '10-Yr Frame', 'Structural warranty')),
                const SizedBox(width: 12),
                Expanded(child: _trust(Icons.local_shipping_outlined, 'White Glove', 'Assembly included')),
                const SizedBox(width: 12),
                Expanded(child: _trust(Icons.eco_outlined, '100% Provenance', 'Organic fibers')),
              ]),
            ]),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 12 + MediaQuery.of(context).padding.bottom),
            decoration: const BoxDecoration(color: C.bg, border: Border(top: BorderSide(color: C.border))),
            child: Row(children: [
              Expanded(
                flex: 3,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                    Text('Total: ', style: sans(13, color: C.muted)),
                    Flexible(child: Text(inr(total), style: sans(22, w: 700), overflow: TextOverflow.ellipsis)),
                  ]),
                  const SizedBox(height: 2),
                  Text('${p.configs[config].label} • ${fabricOpts[fabric].label} • ${colorOpts[color].name}', maxLines: 1, overflow: TextOverflow.ellipsis, style: sans(13, color: C.ink.withValues(alpha: 0.8))),
                ]),
              ),
              const SizedBox(width: 14),
              Expanded(
                flex: 7,
                child: BlackButton('', height: 62, onTap: () {
                  app.addToCart(CartItem(
                    product: p,
                    color: colorOpts[color].name == 'Dusk Blue' ? 'Dusk Blue' : colorOpts[color].name,
                    fabricIdx: fabric,
                    size: p.configs[config].label,
                    unit: price,
                    qty: qty,
                  ));
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('${p.name} added to your bag'),
                    action: SnackBarAction(
                        label: 'View Bag',
                        textColor: Colors.white,
                        onPressed: () {
                          Navigator.of(context).popUntil((r) => r.isFirst);
                          app.setTab(3);
                        }),
                  ));
                },
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Flexible(child: Text('Add to Cart • ${inr(total)}', maxLines: 1, overflow: TextOverflow.ellipsis, style: sans(15, w: 600, color: Colors.white))),
                    ])),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _glass(Widget child) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
        child: child,
      );

  Widget _heading(String l, String r, {bool rust = false}) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(l, style: sans(19, w: 500)),
        Text(r, style: sans(rust ? 16 : 14.5, w: rust ? 500 : 400, color: rust ? C.rust : C.muted)),
      ]);

  Widget _fabricCard(int i) {
    final f = fabricOpts[i];
    final sel = fabric == i;
    const icons = [Icons.texture, Icons.blur_on, Icons.layers_outlined];
    return GestureDetector(
      onTap: () => setState(() => fabric = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        height: 110,
        decoration: BoxDecoration(color: sel ? const Color(0xFF211F1C) : C.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: sel ? C.ink : C.border)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icons[i], size: 22, color: sel ? Colors.white : C.ink),
          const SizedBox(height: 8),
          Text(f.label, style: sans(16, w: 600, color: sel ? Colors.white : C.ink)),
          const SizedBox(height: 4),
          Text(f.delta == 0 ? 'Included' : '+${inr(f.delta)}', style: sans(14, w: f.delta == 0 ? 400 : 500, color: sel ? Colors.white54 : C.rust)),
        ]),
      ),
    );
  }

  Widget _configBar() => Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(color: C.surface2.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(34), border: Border.all(color: C.border)),
        child: Row(children: [
          for (var i = 0; i < p.configs.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => config = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  height: 66,
                  decoration: BoxDecoration(color: config == i ? C.ink : Colors.transparent, borderRadius: BorderRadius.circular(30)),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Flexible(child: Text(p.configs[i].label, maxLines: 1, overflow: TextOverflow.ellipsis, style: sans(16, w: 600, color: config == i ? Colors.white : C.ink.withValues(alpha: 0.8)))),
                      if (config == i) ...[
                        const SizedBox(width: 6),
                        Container(width: 6, height: 6, decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle)),
                      ],
                    ]),
                    const SizedBox(height: 3),
                    Text(p.configs[i].sub, style: sans(13.5, w: p.configs[i].delta == 0 ? 400 : 500, color: config == i ? Colors.white54 : (p.configs[i].delta == 0 ? C.muted : C.rust))),
                  ]),
                ),
              ),
            ),
        ]),
      );

  Widget _expand(IconData icon, String title, String body) => Container(
        decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: C.border)),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
            expandedAlignment: Alignment.centerLeft,
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(22))),
            collapsedShape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(22))),
            leading: Icon(icon, color: C.rust, size: 22),
            title: Text(title, style: sans(17, w: 500)),
            iconColor: C.ink,
            collapsedIconColor: C.ink,
            children: [Text(body, style: sans(14.5, color: C.ink.withValues(alpha: 0.75), h: 1.5))],
          ),
        ),
      );

  Widget _trust(IconData i, String t, String s) => Container(
        height: 124,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: C.border)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(i, color: C.rust, size: 26),
          const SizedBox(height: 8),
          Text(t, textAlign: TextAlign.center, style: sans(13.5, w: 700, h: 1.2)),
          const SizedBox(height: 3),
          Text(s, textAlign: TextAlign.center, style: sans(12.5, color: C.muted, h: 1.25)),
        ]),
      );
}
