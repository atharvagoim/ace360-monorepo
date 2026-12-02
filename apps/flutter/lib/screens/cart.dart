import 'package:flutter/material.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'checkout.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final ctrl = TextEditingController(text: 'SOFAFIRST');
  String? error;

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final n = app.cartCount;
    return SafeArea(
      bottom: false,
      child: Column(children: [
        Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: const BoxDecoration(color: C.bg, border: Border(bottom: BorderSide(color: C.border, width: 0.8))),
          child: Row(children: [
            IconTap(Icons.arrow_back, onTap: () => app.setTab(1)),
            const SizedBox(width: 16),
            Expanded(child: Text('Shopping Bag ($n ${n == 1 ? 'item' : 'items'})', style: serif(20, w: 600), maxLines: 1, overflow: TextOverflow.ellipsis)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(color: C.surface2, borderRadius: BorderRadius.circular(18)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.lock, size: 14, color: C.rust),
                const SizedBox(width: 6),
                Text('SECURE', style: sans(12, w: 600, ls: 1, color: C.muted)),
              ]),
            ),
          ]),
        ),
        Expanded(child: app.cart.isEmpty ? _empty(app) : _body(app)),
      ]),
    );
  }

  Widget _empty(AppState app) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.shopping_bag_outlined, size: 54, color: C.muted),
            const SizedBox(height: 16),
            Text('Your bag is empty', style: serif(26)),
            const SizedBox(height: 8),
            Text('Browse the collection and add a handcrafted piece.', textAlign: TextAlign.center, style: sans(15, color: C.muted)),
            const SizedBox(height: 22),
            BlackButton('Continue Shopping', height: 50, onTap: () => app.setTab(1)),
          ]),
        ),
      );

  Widget _body(AppState app) {
    final freeShip = app.shippingFee == 0;
    return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 28), children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('BESPOKE ATELIER ORDER', style: sans(13.5, w: 500, ls: 0.8, color: C.muted)),
        Row(children: [
          const Icon(Icons.verified_outlined, size: 16, color: C.green),
          const SizedBox(width: 6),
          Text('Handcrafted to order', style: sans(13.5, color: C.green)),
        ]),
      ]),
      const SizedBox(height: 14),
      for (final c in app.cart) ...[
        _CartRow(c),
        const SizedBox(height: 14),
      ],
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: C.surface2.withValues(alpha: 0.7), border: Border.all(color: C.border), borderRadius: BorderRadius.circular(3)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 42, height: 42, decoration: const BoxDecoration(color: C.rustSoft, shape: BoxShape.circle), child: const Icon(Icons.local_shipping_outlined, size: 20, color: C.rust)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Flexible(child: Text('Complimentary White Glove', style: sans(14.5, w: 600), maxLines: 1, overflow: TextOverflow.ellipsis)),
                const SizedBox(width: 8),
                Text(freeShip ? 'INCLUDED' : inr(app.shippingFee), style: sans(12.5, w: 600, color: C.rust)),
              ]),
              const SizedBox(height: 4),
              Text('White Glove Delivery to Mumbai, 400001 • Free on orders over ₹50,000', style: sans(14.5, color: C.muted, h: 1.4)),
              const SizedBox(height: 10),
              Row(children: [
                const Icon(Icons.schedule, size: 15, color: C.muted),
                const SizedBox(width: 6),
                Flexible(child: Text('Estimated Delivery: 8–12 Business Days', style: sans(13, w: 500, color: C.muted))),
              ]),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 18),
      Container(
        height: 58,
        padding: const EdgeInsets.fromLTRB(22, 6, 6, 6),
        decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(30), border: Border.all(color: C.border)),
        child: Row(children: [
          Expanded(
            child: TextField(
              controller: ctrl,
              textCapitalization: TextCapitalization.characters,
              style: sans(16, ls: 0.3),
              onChanged: (_) => setState(() => error = null),
              decoration: InputDecoration(isCollapsed: true, border: InputBorder.none, hintText: 'Promo code', hintStyle: sans(16, color: C.muted)),
            ),
          ),
          BlackButton('Apply', height: 46, onTap: () {
            final e = app.applyPromo(ctrl.text);
            setState(() => error = e);
            FocusScope.of(context).unfocus();
          }),
        ]),
      ),
      if (error != null)
        Padding(padding: const EdgeInsets.only(top: 8, left: 10), child: Text(error!, style: sans(13, color: Colors.red.shade700))),
      if (app.promo != null && app.discount > 0) ...[
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: const Color(0xFFFCEFE4), borderRadius: BorderRadius.circular(26), border: Border.all(color: const Color(0xFFF1C9A8))),
          child: Row(children: [
            const Icon(Icons.local_offer, size: 17, color: C.rust),
            const SizedBox(width: 8),
            Expanded(child: Text('${app.promo} (−${inr(app.discount)} applied)', style: sans(15, w: 600, color: C.rust))),
            GestureDetector(onTap: app.removePromo, child: const Icon(Icons.close, size: 18, color: C.rust)),
          ]),
        ),
      ],
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
        decoration: BoxDecoration(color: Colors.white, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(3)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Order Summary', style: serif(22, w: 600)),
          const SizedBox(height: 12),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 14),
          _line('Subtotal', inr(app.subtotal)),
          _line('Fabric & Custom Crafting', 'Included', vc: C.green),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Row(children: [
              Expanded(child: Row(children: [Flexible(child: Text('White Glove Delivery & Assembly', style: sans(14), maxLines: 1, overflow: TextOverflow.ellipsis)), const SizedBox(width: 6), const Icon(Icons.info_outline, size: 15, color: C.muted)])),
              if (freeShip) ...[
                Text('₹2,999', style: sans(14.5, color: C.muted, deco: TextDecoration.lineThrough)),
                const SizedBox(width: 6),
                Text('FREE', style: sans(15, w: 700, color: C.green)),
              ] else
                Text(inr(app.shippingFee), style: sans(16)),
            ]),
          ),
          if (app.discount > 0) _line('Promotional Discount (${app.promo})', '-${inr(app.discount)}', lc: C.rust, vc: C.rust),
          const SizedBox(height: 10),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 14),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Estimated Total', style: sans(17, w: 600)),
                const SizedBox(height: 2),
                Text('Inclusive of all taxes & GST', style: sans(14, color: C.muted)),
              ]),
            ),
            Text(inr(app.total), style: serif(30, w: 700)),
          ]),
        ]),
      ),
      const SizedBox(height: 22),
      BlackButton('', height: 62, onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CheckoutPage())),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('Proceed to Checkout', style: sans(16.5, w: 600, color: Colors.white)),
            const SizedBox(width: 12),
            Container(width: 6, height: 6, decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle)),
            const SizedBox(width: 12),
            Text(inr(app.total), style: sans(16.5, w: 600, color: Colors.white)),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward, size: 20, color: Colors.white),
          ])),
      const SizedBox(height: 18),
      Center(
        child: GestureDetector(
          onTap: () => app.setTab(1),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.arrow_back, size: 18),
            const SizedBox(width: 8),
            Text('Continue Shopping', style: sans(16, w: 600)),
          ]),
        ),
      ),
    ]);
  }

  Widget _line(String l, String v, {Color? lc, Color? vc}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Flexible(child: Text(l, style: sans(15, color: lc ?? C.ink), maxLines: 1, overflow: TextOverflow.ellipsis)),
          Text(v, style: sans(15, w: vc == null ? 400 : 500, color: vc ?? C.ink)),
        ]),
      );
}

class _CartRow extends StatelessWidget {
  final CartItem c;
  const _CartRow(this.c);
  @override
  Widget build(BuildContext context) {
    final app = context.app;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: C.surface, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(3)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          width: 104,
          height: 104,
          child: Stack(children: [
            Positioned.fill(child: Photo(c.product.cartImage, radius: 2)),
            Positioned(
              left: 5,
              bottom: 5,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(10)),
                child: Text(c.fabric.chip, style: sans(11.5, w: 500)),
              ),
            ),
          ]),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: Text(c.product.name, style: serif(21, w: 600))),
              GestureDetector(
                onTap: () {
                  app.removeFromCart(c);
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${c.product.name} removed')));
                },
                child: const Padding(padding: EdgeInsets.all(2), child: Icon(Icons.close, size: 20, color: C.muted)),
              ),
            ]),
            const SizedBox(height: 4),
            Text('Color: ${c.color} • Fabric: ${c.fabric.cartName} • Size: ${c.size}', style: sans(13.5, color: C.ink.withValues(alpha: 0.75), h: 1.35)),
            const SizedBox(height: 8),
            const Divider(color: C.border, height: 1),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text(inr(c.unit), style: sans(22, w: 700)))),
              QtyStepper(qty: c.qty, onChanged: (q) => app.setQty(c, q)),
            ]),
          ]),
        ),
      ]),
    );
  }
}
