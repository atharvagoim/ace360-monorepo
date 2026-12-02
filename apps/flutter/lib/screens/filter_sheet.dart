import 'package:flutter/material.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';

Future<void> showFilterSheet(BuildContext context) {
  final app = context.appRead;
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: C.bg,
    barrierColor: Colors.black.withValues(alpha: 0.35),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(34))),
    builder: (_) => AppScope(state: app, child: const _FilterSheet()),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet();
  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late double price;
  late Set<String> mats;
  late Set<String> seats;
  bool init = false;

  static const materials = [
    ('Bouclé', 0xFFF1ECE2),
    ('Velvet', 0xFFB5500C),
    ('Linen', 0xFFD9D1C0),
    ('Slate', 0xFF2B2B2B),
  ];
  static const seatOpts = ['2-Seater', '3-Seater', 'L-Shape', 'Ottoman & Modular'];

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    if (!init) {
      price = app.maxPrice;
      mats = Set.of(app.materials);
      seats = Set.of(app.seating);
      init = true;
    }
    final count = app.filtered(price: price, mats: mats, seats: seats, useCategory: false).length;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(26, 14, 26, 18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: C.border, borderRadius: BorderRadius.circular(3)))),
          const SizedBox(height: 22),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Filter Sofas', style: serif(26, w: 600)),
                const SizedBox(height: 4),
                Text('Refine by crafted material & dimension', style: sans(14, color: C.muted)),
              ]),
            ),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(width: 40, height: 40, decoration: const BoxDecoration(color: C.surface2, shape: BoxShape.circle), child: const Icon(Icons.close, size: 20)),
            ),
          ]),
          const SizedBox(height: 14),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 18),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Price Range', style: sans(17, w: 500)),
            Text('Up to ${inr(price.round())}', style: sans(15, w: 500, color: C.rust)),
          ]),
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 4,
              activeTrackColor: C.ink,
              inactiveTrackColor: C.surface2,
              thumbColor: C.ink,
              overlayColor: C.ink.withValues(alpha: 0.08),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9),
            ),
            child: Slider(min: 30000, max: 120000, divisions: 18, value: price.clamp(30000, 120000), onChanged: (v) => setState(() => price = v)),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('₹30,000', style: sans(14, color: C.muted)),
            Text('₹1,20,000+', style: sans(14, color: C.muted)),
          ]),
          const SizedBox(height: 24),
          Text('Material Provenance', style: sans(17, w: 500)),
          const SizedBox(height: 14),
          Row(children: [
            for (final m in materials)
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: GestureDetector(
                  onTap: () => setState(() => mats.contains(m.$1) ? mats.remove(m.$1) : mats.add(m.$1)),
                  child: Column(children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 58,
                      height: 58,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: mats.contains(m.$1) ? C.ink : C.border, width: mats.contains(m.$1) ? 2.2 : 1.2)),
                      child: Container(width: 46, height: 46, decoration: BoxDecoration(color: Color(m.$2), shape: BoxShape.circle, border: Border.all(color: Colors.black.withValues(alpha: 0.06)))),
                    ),
                    const SizedBox(height: 6),
                    Text(m.$1, style: sans(12.5, color: C.muted, w: mats.contains(m.$1) ? 600 : 400)),
                  ]),
                ),
              ),
          ]),
          const SizedBox(height: 22),
          Text('Seating Configuration', style: sans(17, w: 500)),
          const SizedBox(height: 12),
          Wrap(spacing: 10, runSpacing: 10, children: [
            for (final s in seatOpts)
              GestureDetector(
                onTap: () => setState(() => seats.contains(s) ? seats.remove(s) : seats.add(s)),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                  decoration: BoxDecoration(
                    color: seats.contains(s) ? C.ink : C.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: seats.contains(s) ? C.ink : C.border),
                  ),
                  child: Text(s, style: sans(15, w: 500, color: seats.contains(s) ? Colors.white : C.ink)),
                ),
              ),
          ]),
          const SizedBox(height: 22),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(
              flex: 2,
              child: OutlinedButton(
                onPressed: () => setState(() {
                  price = 80000;
                  mats = {};
                  seats = {};
                }),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  shape: const StadiumBorder(),
                  side: const BorderSide(color: C.border, width: 1.4),
                  foregroundColor: C.ink,
                ),
                child: Text('Reset', style: sans(16, w: 600)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 5,
              child: BlackButton('Show $count Pieces', height: 56, fontSize: 16, onTap: () {
                context.appRead.applyFilters(price, mats, seats);
                Navigator.pop(context);
              }),
            ),
          ]),
        ]),
      ),
    );
  }
}
