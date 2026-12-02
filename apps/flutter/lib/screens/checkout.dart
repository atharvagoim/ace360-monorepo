import 'package:flutter/material.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'confirmation.dart';

class _Loc {
  final String label, short, name, street, landmark, city, state, pin, kind;
  const _Loc(this.label, this.short, this.name, this.street, this.landmark, this.city, this.state, this.pin, this.kind);
}

const _locs = [
  _Loc('Home', 'Bandra West, Mumbai', 'Aarav Mehta', '402, Lotus Grandeur, 14th Road', 'Near Joggers Park, Bandra West', 'Mumbai', 'Maharashtra', '400050', 'Residence'),
  _Loc('Office - BKC', 'G Block, Bandra Kurla', 'Aarav Mehta', 'G Block, Bandra Kurla Complex', 'Near Diamond Garden, BKC', 'Mumbai', 'Maharashtra', '400051', 'Office'),
];

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int loc = 0;
  String kind = 'Residence';
  int pay = 0;
  bool submitted = false;
  final name = TextEditingController(text: 'Aarav Mehta');
  final phone = TextEditingController(text: '9820123456');
  final email = TextEditingController(text: 'aarav.mehta@example.com');
  final street = TextEditingController(text: '402, Lotus Grandeur, 14th Road');
  final landmark = TextEditingController(text: 'Near Joggers Park, Bandra West');
  final city = TextEditingController(text: 'Mumbai');
  final state = TextEditingController(text: 'Maharashtra');
  final pin = TextEditingController(text: '400050');

  static const pays = [
    ('Mock UPI / Net Banking', 'Instant virtual transaction approval', Icons.account_balance_outlined, 'UPI (Mock Reference #UPI-9821)'),
    ('Mock Credit/Debit Card', 'Pre-filled tokenized test sandbox', Icons.credit_card, 'Card (Mock Reference #CRD-4417)'),
    ('Pay on Delivery (Demo)', 'Physical POS on assembly completion', Icons.payments_outlined, 'Pay on Delivery (Demo)'),
  ];

  @override
  void dispose() {
    for (final c in [name, phone, email, street, landmark, city, state, pin]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get nameOk => name.text.trim().length >= 2;
  bool get phoneOk => phone.text.replaceAll(RegExp(r'\D'), '').length == 10;
  bool get emailOk => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.text.trim());
  bool get streetOk => street.text.trim().isNotEmpty;
  bool get landmarkOk => landmark.text.trim().isNotEmpty;
  bool get cityOk => city.text.trim().isNotEmpty;
  bool get stateOk => state.text.trim().isNotEmpty;
  bool get pinOk => RegExp(r'^\d{6}$').hasMatch(pin.text.trim());
  bool get allOk => nameOk && phoneOk && emailOk && streetOk && landmarkOk && cityOk && stateOk && pinOk;

  void pick(int i) {
    final l = _locs[i];
    setState(() {
      loc = i;
      kind = l.kind;
      street.text = l.street;
      landmark.text = l.landmark;
      city.text = l.city;
      state.text = l.state;
      pin.text = l.pin;
    });
  }

  void newAddress() {
    setState(() {
      loc = -1;
      kind = 'New address';
      street.clear();
      landmark.clear();
      city.clear();
      state.clear();
      pin.clear();
    });
  }

  void place() {
    final app = context.appRead;
    setState(() => submitted = true);
    if (!allOk) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please complete the highlighted fields')));
      return;
    }
    if (app.cart.isEmpty) return;
    final order = app.placeOrder(
      name: name.text.trim(),
      phone: phone.text.replaceAll(RegExp(r'\D'), ''),
      address: '${street.text.trim()}, ${landmark.text.trim().split(',').last.trim() == city.text.trim() ? '' : ''}${city.text.trim()}, ${pin.text.trim()}',
      payment: pays[pay].$4,
      paymentRef: pays[pay].$1,
    );
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => ConfirmationPage(order)));
  }

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        bottom: false,
        child: Column(children: [
          Container(
            height: 58,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: C.border, width: 0.8))),
            child: Row(children: [
              IconTap(Icons.arrow_back_ios_new, size: 20, onTap: () => Navigator.pop(context)),
              Expanded(child: Center(child: Text('Checkout', style: serif(21, w: 600)))),
              const IconTap(Icons.lock_outline, size: 22),
            ]),
          ),
          _stepper(),
          Expanded(
            child: ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 16), children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Saved Locations', style: sans(15, w: 600)),
                GestureDetector(onTap: newAddress, child: Text('+ New Address', style: sans(12.5, w: 600, color: C.rust))),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                for (var i = 0; i < _locs.length; i++) ...[
                  Expanded(child: _locChip(i)),
                  if (i == 0) const SizedBox(width: 12),
                ],
              ]),
              const SizedBox(height: 22),
              _section(Icons.badge_outlined, 'Contact Information', 'Step 2.1', [
                _label('Full Name'),
                _field(name, ok: nameOk, action: TextInputAction.next),
                const SizedBox(height: 18),
                _label('Phone Number'),
                _phone(),
                const SizedBox(height: 18),
                _label('Email Address'),
                _field(email, ok: emailOk, type: TextInputType.emailAddress),
                const SizedBox(height: 8),
                Text('Order invoices & dispatch tracking are dispatched here.', style: sans(13, color: C.muted)),
              ]),
              const SizedBox(height: 22),
              _section(Icons.location_on_outlined, 'Delivery Address', kind, [
                _label('Street Address / Apartment'),
                _field(street, ok: streetOk),
                const SizedBox(height: 18),
                _label('Landmark / Locality Area'),
                _field(landmark, ok: landmarkOk),
                const SizedBox(height: 18),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_label('City'), _field(city, ok: cityOk, check: false)])),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_label('State'), _field(state, ok: stateOk, check: false)])),
                ]),
                const SizedBox(height: 18),
                _label('PIN Code'),
                _field(pin, ok: pinOk, check: false, type: TextInputType.number, mono: true, maxLen: 6, trailing: pinOk
                    ? Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: C.greenChip, borderRadius: BorderRadius.circular(14)),
                        child: Text('Eligible for White Glove', style: sans(12, w: 600, color: C.greenInk)),
                      )
                    : null),
              ]),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: const Color(0xFFF7F1EA), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFEBC2A0))),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(width: 44, height: 44, decoration: const BoxDecoration(color: C.ink, shape: BoxShape.circle), child: const Icon(Icons.handyman_outlined, color: Colors.white, size: 21)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Expanded(child: Text('Complimentary White Glove Delivery', style: sans(16, w: 600, h: 1.3))),
                        const SizedBox(width: 6),
                        const Chip2('Selected', bg: C.rustSoft, fg: C.rust, size: 11.5),
                      ]),
                      const SizedBox(height: 6),
                      Text('Includes in-room placement, assembly, and packaging removal. Estimated by Oct 24 - 26.', style: sans(14, color: C.ink.withValues(alpha: 0.78), h: 1.4)),
                      const SizedBox(height: 10),
                      Row(children: [
                        const Icon(Icons.schedule, size: 14, color: C.rust),
                        const SizedBox(width: 6),
                        Expanded(child: Text('Delivered via dedicated architectural freight team', style: sans(12, w: 600, color: C.rust))),
                      ]),
                    ]),
                  ),
                ]),
              ),
              const SizedBox(height: 22),
              _orderCard(app),
              const SizedBox(height: 22),
              _payment(),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                decoration: BoxDecoration(color: C.surface2, borderRadius: BorderRadius.circular(14)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.view_in_ar_outlined, size: 15, color: C.muted),
                  const SizedBox(width: 6),
                  Text('10-Year Frame Warranty', style: sans(12, color: C.muted)),
                  const SizedBox(width: 10),
                  Text('•', style: sans(12, color: C.muted)),
                  const SizedBox(width: 10),
                  const Icon(Icons.verified_outlined, size: 15, color: C.rust),
                  const SizedBox(width: 6),
                  Text('30-Day Comfort Guarantee', style: sans(12, color: C.muted)),
                ]),
              ),
            ]),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 10 + MediaQuery.of(context).padding.bottom),
            color: C.bg,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              BlackButton('', height: 62, onTap: app.cart.isEmpty ? null : place,
                  child: Row(children: [
                    const Icon(Icons.lock_open, size: 20, color: Colors.white),
                    const SizedBox(width: 10),
                    Text('Place Demo Order', style: sans(16.5, w: 600, color: Colors.white)),
                    const Spacer(),
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                    const SizedBox(width: 10),
                    Text(inr(app.total), style: sans(17, w: 700, color: Colors.white)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 19, color: Colors.white),
                  ])),
              const SizedBox(height: 10),
              Text('By continuing, you acknowledge this is a Flutter prototype demonstration environment.', textAlign: TextAlign.center, style: sans(12.5, color: C.muted, h: 1.35)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _stepper() {
    Widget dot(Widget child, bool active) => Container(
        width: 26, height: 26, alignment: Alignment.center, decoration: BoxDecoration(color: active ? C.ink : C.surface2, shape: BoxShape.circle), child: child);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
      child: Row(children: [
        dot(const Icon(Icons.check, size: 15, color: C.muted), false),
        const SizedBox(width: 8),
        Text('1. Bag', style: sans(12.5, color: C.muted)),
        const SizedBox(width: 10),
        Text('→', style: sans(12, color: C.border)),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.only(bottom: 4),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: C.rust, width: 1.6))),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              dot(Text('2', style: sans(12.5, w: 600, color: Colors.white)), true),
              const SizedBox(width: 8),
              Flexible(child: Text('Delivery & Address', maxLines: 1, overflow: TextOverflow.ellipsis, style: sans(12.5, w: 600))),
            ]),
          ),
        ),
        const SizedBox(width: 10),
        Text('→', style: sans(12, color: C.border)),
        const SizedBox(width: 10),
        dot(Text('3', style: sans(12.5, color: C.muted)), false),
        const SizedBox(width: 8),
        Text('Confirmation', style: sans(12, color: C.muted)),
      ]),
    );
  }

  Widget _locChip(int i) {
    final l = _locs[i];
    final sel = loc == i;
    return GestureDetector(
      onTap: () => pick(i),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: sel ? C.bg : C.surface, borderRadius: BorderRadius.circular(26), border: Border.all(color: sel ? C.ink : C.border, width: sel ? 1.6 : 1)),
        child: Row(children: [
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(color: sel ? C.rust : Colors.transparent, shape: BoxShape.circle, border: Border.all(color: sel ? C.rust : C.muted, width: 1.2)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.label, style: sans(14, w: 600), maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(l.short, style: sans(13, color: C.muted), maxLines: 1, overflow: TextOverflow.ellipsis),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _section(IconData icon, String title, String tag, List<Widget> children) => Container(
        padding: const EdgeInsets.all(20),
        decoration: cardBox(radius: 22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, size: 19, color: C.rust),
            const SizedBox(width: 8),
            Expanded(child: Text(title, style: serif(22, w: 600))),
            Text(tag, style: sans(12.5, color: C.muted.withValues(alpha: 0.7))),
          ]),
          const SizedBox(height: 20),
          ...children,
        ]),
      );

  Widget _label(String t) => Padding(padding: const EdgeInsets.only(bottom: 8, left: 2), child: Text(t, style: sans(14, w: 500, color: C.ink.withValues(alpha: 0.85))));

  Widget _field(TextEditingController c,
      {required bool ok, bool check = true, TextInputType? type, bool mono = false, int? maxLen, Widget? trailing, TextInputAction? action}) {
    final bad = submitted && !ok;
    return Container(
      height: 52,
      padding: const EdgeInsets.only(left: 18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(26), border: Border.all(color: bad ? Colors.red.shade400 : Colors.transparent)),
      child: Row(children: [
        Expanded(
          child: TextField(
            controller: c,
            keyboardType: type,
            textInputAction: action,
            maxLength: maxLen,
            onChanged: (_) => setState(() {}),
            style: mono ? sans(15.5, family: 'monospace', ls: 1) : sans(16),
            decoration: const InputDecoration(isCollapsed: true, border: InputBorder.none, counterText: ''),
          ),
        ),
        if (trailing != null) trailing,
        if (check)
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Icon(ok ? Icons.check_circle_outline : Icons.error_outline, size: 20, color: ok ? C.rust : Colors.red.shade400),
          ),
      ]),
    );
  }

  Widget _phone() {
    final bad = submitted && !phoneOk;
    return Container(
      height: 52,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(26), border: Border.all(color: bad ? Colors.red.shade400 : Colors.transparent)),
      child: Row(children: [
        Container(
          width: 84,
          decoration: BoxDecoration(color: C.surface2, borderRadius: const BorderRadius.horizontal(left: Radius.circular(26))),
          alignment: Alignment.center,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text('🇮🇳', style: sans(15)),
            const SizedBox(width: 6),
            Text('+91', style: sans(15, w: 500)),
          ]),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: TextField(
            controller: phone,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            onChanged: (_) => setState(() {}),
            style: sans(16, ls: 0.5),
            decoration: const InputDecoration(isCollapsed: true, border: InputBorder.none, counterText: ''),
          ),
        ),
        Padding(padding: const EdgeInsets.only(right: 14), child: Icon(phoneOk ? Icons.verified_outlined : Icons.error_outline, size: 20, color: phoneOk ? C.rust : Colors.red.shade400)),
      ]),
    );
  }

  Widget _orderCard(AppState app) => Container(
        padding: const EdgeInsets.all(20),
        decoration: cardBox(radius: 22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.weekend_outlined, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text('Curated Order (${app.cartCount} ${app.cartCount == 1 ? 'Item' : 'Items'})', style: serif(19, w: 600))),
            Text('Ref: SL-8924', style: sans(12.5, color: C.muted)),
          ]),
          const SizedBox(height: 16),
          for (final c in app.cart)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(children: [
                Container(width: 36, height: 36, decoration: const BoxDecoration(color: C.surface2, shape: BoxShape.circle), child: const Icon(Icons.weekend_outlined, size: 17, color: C.muted)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('${c.product.name.split(' ').first} ${c.size.replaceAll(' ', '-')}${c.qty > 1 ? ' × ${c.qty}' : ''}', style: sans(15, w: 600)),
                    Text('${c.fabric.label} • ${c.color}', style: sans(13, color: C.muted)),
                  ]),
                ),
                Text(inr(c.line), style: sans(15, w: 600)),
              ]),
            ),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 14),
          _row('Subtotal', inr(app.subtotal)),
          _row('White Glove Shipping & Assembly', app.shippingFee == 0 ? 'Free' : inr(app.shippingFee)),
          if (app.discount > 0) _row('Promo (${app.promo})', '-${inr(app.discount)}', color: C.rust),
          _row('GST & Harmonized Cess (18%)', 'Included'),
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total Payable', style: sans(16, w: 700)),
            Text(inr(app.total), style: sans(24, w: 700)),
          ]),
        ]),
      );

  Widget _row(String l, String v, {Color? color}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Flexible(child: Text(l, style: sans(13, color: color ?? C.ink.withValues(alpha: 0.85)))),
          Text(v, style: sans(13, color: color ?? C.ink.withValues(alpha: 0.85))),
        ]),
      );

  Widget _payment() => Container(
        padding: const EdgeInsets.all(20),
        decoration: cardBox(radius: 22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.credit_card, size: 20, color: C.rust),
            const SizedBox(width: 8),
            Expanded(child: Text('Payment Preference', style: serif(19, w: 600))),
            const Chip2('Mock Sandbox', bg: Color(0xFFFFF0C9), fg: Color(0xFF8A5A00), size: 12),
          ]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: C.surface2, borderRadius: BorderRadius.circular(18)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.info_outline, size: 18, color: C.rust),
              const SizedBox(width: 10),
              Expanded(
                child: Text.rich(TextSpan(style: sans(13.5, color: C.ink.withValues(alpha: 0.8), h: 1.35), children: [
                  TextSpan(text: 'Demo Checkout Mode', style: sans(13.5, w: 700)),
                  const TextSpan(text: ' — No live charge will be made. Simulated verification will validate addresses and order payload.'),
                ])),
              ),
            ]),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < pays.length; i++) ...[
            GestureDetector(
              onTap: () => setState(() => pay = i),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                decoration: BoxDecoration(color: C.bg, borderRadius: BorderRadius.circular(30), border: Border.all(color: pay == i ? C.ink : C.border, width: pay == i ? 1.8 : 1)),
                child: Row(children: [
                  Container(
                    width: 22,
                    height: 22,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: pay == i ? C.ink : C.muted, width: 1.5)),
                    child: pay == i ? Container(width: 12, height: 12, decoration: const BoxDecoration(color: C.ink, shape: BoxShape.circle)) : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(pays[i].$1, style: sans(15, w: 600)),
                      Text(pays[i].$2, style: sans(13, color: C.muted)),
                    ]),
                  ),
                  Icon(pays[i].$3, size: 20, color: C.muted),
                ]),
              ),
            ),
            if (i < pays.length - 1) const SizedBox(height: 12),
          ],
        ]),
      );
}
