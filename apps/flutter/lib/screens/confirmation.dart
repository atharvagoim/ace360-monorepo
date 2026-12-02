import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';

class ConfirmationPage extends StatelessWidget {
  final Order o;
  const ConfirmationPage(this.o, {super.key});

  void _home(BuildContext context) {
    context.appRead.setTab(0);
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final first = o.name.trim().split(' ').first;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _home(context);
      },
      child: Scaffold(
        backgroundColor: C.bg,
        body: SafeArea(
          bottom: false,
          child: Column(children: [
            Container(
              height: 62,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: C.border, width: 0.8))),
              child: Row(children: [
                Container(width: 14, height: 14, decoration: const BoxDecoration(color: Color(0xFFFFA678), shape: BoxShape.circle)),
                const Spacer(),
                const Logo(),
                const Spacer(),
                GestureDetector(
                  onTap: () => _home(context),
                  child: Container(width: 40, height: 40, decoration: const BoxDecoration(color: C.surface2, shape: BoxShape.circle), child: const Icon(Icons.close, size: 20)),
                ),
              ]),
            ),
            Expanded(
              child: ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [
                _hero(context, first),
                const SizedBox(height: 18),
                _journey(),
                const SizedBox(height: 18),
                _details(),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(color: const Color(0xFFEFECE6), borderRadius: BorderRadius.circular(28), border: Border.all(color: C.border)),
                  child: Row(children: [
                    Container(width: 44, height: 44, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: const Icon(Icons.support_agent, color: C.rust, size: 22)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Personal Atelier Concierge', style: sans(15, w: 600)),
                        const SizedBox(height: 2),
                        Text('Questions about customization or delivery scheduling? Our design masters are on standby.', style: sans(14, color: C.ink.withValues(alpha: 0.75), h: 1.35)),
                      ]),
                    ),
                    const Icon(Icons.chevron_right, color: C.muted),
                  ]),
                ),
                const SizedBox(height: 22),
                OutlinedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Live atelier tracking will activate once woodworking begins'))),
                  icon: const Icon(Icons.show_chart, size: 20, color: C.ink),
                  label: Text('Track Order Status', style: sans(16, w: 600)),
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(60), shape: const StadiumBorder(), side: const BorderSide(color: C.border, width: 1.4)),
                ),
                const SizedBox(height: 14),
                BlackButton('Continue Shopping', height: 62, fontSize: 16.5, trailing: Icons.arrow_forward, onTap: () => _home(context)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _hero(BuildContext context, String first) => Container(
        padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
        decoration: cardBox(radius: 34),
        child: Column(children: [
          Stack(clipBehavior: Clip.none, children: [
            Container(
              width: 92,
              height: 92,
              decoration: const BoxDecoration(color: Color(0xFFF1EEE9), shape: BoxShape.circle),
              child: Container(
                margin: const EdgeInsets.all(14),
                decoration: const BoxDecoration(color: Color(0xFFE7E3DC), shape: BoxShape.circle),
                child: const Icon(Icons.check_circle, size: 40, color: C.rust),
              ),
            ),
            Positioned(
              right: -2,
              bottom: 0,
              child: Container(width: 28, height: 28, decoration: const BoxDecoration(color: C.ink, shape: BoxShape.circle), child: const Icon(Icons.weekend, size: 15, color: Colors.white)),
            ),
          ]),
          const SizedBox(height: 22),
          Text('Order Placed Successfully!', textAlign: TextAlign.center, style: serif(27, w: 600)),
          const SizedBox(height: 10),
          Text('Thank you, $first. Your bespoke sofa is now being handcrafted in our atelier.', textAlign: TextAlign.center, style: sans(16, color: C.ink.withValues(alpha: 0.8), h: 1.45)),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: '#${o.ref}'));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order reference copied')));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
              decoration: BoxDecoration(color: C.surface2.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(24), border: Border.all(color: C.border)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text('ORDER REF', style: sans(12, w: 500, ls: 1.2, color: C.muted)),
                const SizedBox(width: 10),
                Text('#${o.ref}', style: sans(16.5, w: 700)),
                const SizedBox(width: 10),
                const Icon(Icons.copy_outlined, size: 16),
              ]),
            ),
          ),
          const SizedBox(height: 18),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 16),
          Row(children: [
            const Icon(Icons.local_shipping_outlined, size: 20, color: C.rust),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('ESTIMATED DELIVERY', style: sans(11.5, w: 500, ls: 0.6, color: C.muted)),
                Text('October 24 – 26, 2025', style: sans(15.5, w: 600)),
              ]),
            ),
            const Chip2('Ships in 5–7 days', bg: Color(0xFFFBDCCB), fg: C.rust, size: 12),
          ]),
        ]),
      );

  Widget _journey() {
    Widget step(Widget icon, String t, String s, {bool done = false, bool active = false}) => Expanded(
          child: Column(children: [
            icon,
            const SizedBox(height: 8),
            FittedBox(fit: BoxFit.scaleDown, child: Text(t, textAlign: TextAlign.center, style: sans(12, w: done || active ? 600 : 500, color: done || active ? C.ink : C.muted, h: 1.15))),
            const SizedBox(height: 2),
            Text(s, textAlign: TextAlign.center, style: sans(11, color: active ? C.rust : C.muted)),
          ]),
        );
    Widget circle(IconData i, {bool done = false, bool active = false}) => Stack(clipBehavior: Clip.none, children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: done ? C.ink : (active ? C.bg : C.surface2),
              shape: BoxShape.circle,
              border: active ? Border.all(color: C.rust, width: 1.8) : null,
            ),
            child: Icon(i, size: 18, color: done ? Colors.white : (active ? C.rust : C.muted)),
          ),
          if (active) Positioned(right: -1, top: -1, child: Container(width: 10, height: 10, decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle))),
        ]);
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 22),
      decoration: cardBox(radius: 30),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Craftsmanship Journey', style: serif(20, w: 600)),
          Text('LIVE ATELIER', style: sans(11.5, w: 600, ls: 0.5, color: C.rust)),
        ]),
        const SizedBox(height: 22),
        Stack(children: [
          Positioned(
            top: 19,
            left: 30,
            right: 30,
            child: Row(children: [
              Expanded(child: Container(height: 2, color: C.ink)),
              Expanded(child: Container(height: 2, color: C.rust)),
              Expanded(child: Container(height: 2, color: C.border)),
            ]),
          ),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            step(circle(Icons.check, done: true), 'Order\nPlaced', 'Confirmed', done: true),
            step(circle(Icons.carpenter, active: true), 'Woodworking', 'In Progress', active: true),
            step(circle(Icons.texture), 'Upholstery', 'Tailoring'),
            step(circle(Icons.workspace_premium_outlined), 'White Glove', 'Room Setup'),
          ]),
        ]),
      ]),
    );
  }

  Widget _details() => Container(
        padding: const EdgeInsets.fromLTRB(22, 22, 22, 22),
        decoration: cardBox(radius: 30),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Order Details', style: serif(22, w: 600)),
            Chip2('${o.items.length} Bespoke Items', bg: C.surface2, fg: C.ink, size: 12),
          ]),
          const SizedBox(height: 14),
          const Divider(color: C.border, height: 1),
          for (final c in o.items) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Photo(c.product.cartImage, radius: 10, width: 88, height: 88),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Expanded(child: Text('${c.product.name.split(' ').first} Bespoke ${c.product.category == 'Sectionals' ? 'Sectional' : 'Sofa'}', style: serif(17, w: 600))),
                      const SizedBox(width: 8),
                      Text(inr(c.line), style: sans(19, w: 700)),
                    ]),
                    const SizedBox(height: 4),
                    Text('${c.size} • ${c.color} • ${c.fabric.cartName}', style: sans(14, color: C.ink.withValues(alpha: 0.75), h: 1.35)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Container(width: 13, height: 13, decoration: BoxDecoration(color: Color(_colorRgb(c.color)), shape: BoxShape.circle, border: Border.all(color: Colors.black12))),
                      const SizedBox(width: 8),
                      Text('Qty: ${c.qty}', style: sans(13, color: C.muted)),
                    ]),
                  ]),
                ),
              ]),
            ),
            const Divider(color: C.border, height: 1),
          ],
          const SizedBox(height: 16),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Padding(padding: EdgeInsets.only(top: 2), child: Icon(Icons.location_on_outlined, size: 20, color: C.muted)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('WHITE GLOVE DELIVERY ADDRESS', style: sans(11.5, w: 500, ls: 0.5, color: C.muted)),
                const SizedBox(height: 4),
                Text(o.address, style: sans(16, h: 1.35)),
                const SizedBox(height: 6),
                Text('Recipient: ${o.name} (+91 ${o.phone.length == 10 ? '${o.phone.substring(0, 5)} ${o.phone.substring(5)}' : o.phone})', style: sans(12.5, w: 500, color: C.rust)),
              ]),
            ),
          ]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: C.surface2.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(14), border: Border.all(color: C.border)),
            child: Row(children: [
              Container(width: 40, height: 40, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: const Icon(Icons.account_balance_outlined, size: 19)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('PAYMENT METHOD', style: sans(11, w: 500, ls: 0.5, color: C.muted)),
                  Text(o.payment, style: sans(14.5, w: 600)),
                ]),
              ),
              Chip2(o.payment.startsWith('Pay on') ? 'PENDING' : 'PAID', bg: o.payment.startsWith('Pay on') ? const Color(0xFFFFF0C9) : C.greenChip, fg: o.payment.startsWith('Pay on') ? const Color(0xFF8A5A00) : C.greenInk, size: 11.5),
            ]),
          ),
          const SizedBox(height: 18),
          _tot('Subtotal', inr(o.subtotal)),
          if (o.discount > 0) _tot('Promotional Discount', '-${inr(o.discount)}', rust: true),
          _tot('White Glove Room Delivery & Assembly', o.shipping == 0 ? 'COMPLIMENTARY' : inr(o.shipping), rust: o.shipping == 0, small: o.shipping == 0),
          _tot('Craft Atelier Insurance', 'INCLUDED', rust: true, small: true),
          const SizedBox(height: 12),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 14),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total Paid', style: serif(21, w: 600)),
            Text(inr(o.total), style: sans(26, w: 700)),
          ]),
        ]),
      );

  int _colorRgb(String name) {
    switch (name) {
      case 'Slate Grey':
        return 0xFF54565B;
      case 'Sand Linen':
        return 0xFFE0D2B8;
      case 'Olive Green':
        return 0xFF55664A;
    }
    for (final c in colorOpts) {
      if (c.name == name) return c.rgb;
    }
    return 0xFFE3DED4;
  }

  Widget _tot(String l, String v, {bool rust = false, bool small = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(l, style: sans(14.5, color: C.ink.withValues(alpha: 0.8)))),
          const SizedBox(width: 12),
          Text(v, style: sans(small ? 12.5 : 14.5, w: rust ? 600 : 400, color: rust ? C.rust : C.ink.withValues(alpha: 0.85))),
        ]),
      );
}
