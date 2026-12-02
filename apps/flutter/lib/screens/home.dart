import 'package:flutter/material.dart';
import '../data.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'filter_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int swatch = 0;
  String chip = 'All';

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    return SafeArea(
      bottom: false,
      child: Column(children: [
        TopBar(
          leading: IconTap(Icons.menu, onTap: () => app.scaffoldKey.currentState?.openDrawer()),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('You’re all caught up'))),
              child: Stack(clipBehavior: Clip.none, children: [
                const Icon(Icons.notifications_none, size: 24),
                Positioned(right: 1, top: 0, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle))),
              ]),
            ),
            const SizedBox(width: 12),
            ClipOval(child: Image.asset('assets/images/avatar.jpg', width: 34, height: 34, fit: BoxFit.cover)),
          ]),
        ),
        Expanded(
          child: ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 28), children: [
            Row(children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => app.setTab(1),
                  child: Container(
                    height: 54,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(30), border: Border.all(color: C.border)),
                    child: Row(children: [
                      const Icon(Icons.search, color: C.muted, size: 22),
                      const SizedBox(width: 12),
                      Text('Find your perfect sofa', style: sans(16, color: C.muted)),
                    ]),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () => showFilterSheet(context),
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: C.border)),
                  child: const Icon(Icons.tune, size: 22),
                ),
              ),
            ]),
            const SizedBox(height: 18),
            _hero(app),
            const SizedBox(height: 24),
            _chips(app),
            const SizedBox(height: 26),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Featured Sofas', style: serif(24, w: 600)),
                  const SizedBox(height: 4),
                  Text('Signature silhouettes designed for enduring comfort', style: sans(14.5, color: C.muted, h: 1.35)),
                ]),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  app.setCategory('Sofas');
                  app.setTab(1);
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(children: [
                    Text('View\nall', style: sans(14, w: 600, color: C.rust, h: 1.15)),
                    const SizedBox(width: 6),
                    const Icon(Icons.chevron_right, size: 18, color: C.rust),
                  ]),
                ),
              ),
            ]),
            const SizedBox(height: 16),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: _smallCard(productById('luna'))),
              const SizedBox(width: 12),
              Expanded(child: _smallCard(productById('kanso'))),
            ]),
            const SizedBox(height: 14),
            _oslo(productById('oslo')),
            const SizedBox(height: 22),
            _arrivals(app),
          ]),
        ),
      ]),
    );
  }

  Widget _hero(AppState app) => GestureDetector(
        onTap: () {
          app.setCategory('Sofas');
          app.setTab(1);
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: SizedBox(
            height: 288,
            child: Stack(fit: StackFit.expand, children: [
              Image.asset('assets/images/hero.jpg', fit: BoxFit.cover, alignment: const Alignment(0.2, 0.2)),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black.withValues(alpha: 0.18), Colors.black.withValues(alpha: 0.62)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(26, 0, 20, 24),
                child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('ARTISANAL WORKSHOP', style: sans(11, w: 500, ls: 1.6, color: Colors.white.withValues(alpha: 0.82))),
                  const SizedBox(height: 6),
                  Text('Crafted For Serenity', style: serif(31, w: 500, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('Bespoke handcrafted living room pieces', style: sans(14.5, color: Colors.white.withValues(alpha: 0.85))),
                  const SizedBox(height: 16),
                  Container(
                    height: 46,
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text('Explore Collection', style: sans(16, w: 600)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 18),
                    ]),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      );

  Widget _chips(AppState app) {
    Widget c(String label, IconData? icon, {bool dark = false}) {
      final sel = chip == label;
      return Padding(
        padding: const EdgeInsets.only(right: 10),
        child: GestureDetector(
          onTap: () {
            setState(() => chip = label);
            if (label != 'All') {
              app.setCategory(label == 'Modular' ? 'Modular' : label);
              app.setTab(1);
              Future.delayed(const Duration(milliseconds: 300), () {
                if (mounted) setState(() => chip = 'All');
              });
            }
          },
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: sel ? C.ink : C.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: sel ? C.ink : C.border),
            ),
            child: Row(children: [
              if (icon != null) ...[Icon(icon, size: 18, color: sel ? Colors.white : C.ink), const SizedBox(width: 8)],
              Text(label, style: sans(15, w: 600, color: sel ? Colors.white : C.ink)),
            ]),
          ),
        ),
      );
    }

    return SizedBox(
      height: 46,
      child: ListView(scrollDirection: Axis.horizontal, children: [
        c('All', Icons.apps),
        c('Sofas', Icons.weekend_outlined),
        c('Sectionals', Icons.chair_outlined),
        c('Recliners', Icons.event_seat_outlined),
        c('Modular', Icons.view_module_outlined),
      ]),
    );
  }

  Widget _smallCard(Product p) => GestureDetector(
        onTap: () => openProduct(context, p),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: cardBox(radius: 22),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            AspectRatio(
              aspectRatio: 1.05,
              child: Stack(children: [
                Positioned.fill(child: Photo(p.id == 'luna' ? 'assets/images/luna.jpg' : 'assets/images/kanso_taupe.jpg', radius: 30)),
                Positioned(right: 8, top: 8, child: HeartButton(p.id, size: 32)),
                Positioned(left: 8, bottom: 8, child: RatingChip(p.rating)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 12, 4, 6),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.tagline, style: sans(13, color: C.muted), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text(p.name, style: serif(20, w: 600))),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                    Text(inr(p.homePrice!), style: sans(20, w: 700)),
                    const SizedBox(width: 8),
                    if (p.homeOld != null) Text(inr(p.homeOld!), style: sans(11.5, color: C.muted, deco: TextDecoration.lineThrough)),
                    if (p.homeBadge != null) Text(p.homeBadge!, style: sans(11.5, w: 500, color: C.rust)),
                  ]),
                ),
              ]),
            ),
          ]),
        ),
      );

  Widget _oslo(Product p) => GestureDetector(
        onTap: () => openProduct(context, p),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: cardBox(radius: 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            AspectRatio(
              aspectRatio: 1.35,
              child: Stack(children: [
                Positioned.fill(child: Photo(p.image, radius: 34)),
                Positioned(right: 10, top: 10, child: HeartButton(p.id, size: 34)),
                Positioned(left: 10, bottom: 10, child: RatingChip(p.rating)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 16, 8, 6),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(width: 7, height: 7, decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle)),
                  const SizedBox(width: 8),
                  Text('MODULAR CONFIG', style: sans(11.5, w: 500, ls: 1.2, color: C.muted)),
                ]),
                const SizedBox(height: 8),
                Text('Oslo Modular', style: serif(24, w: 600)),
                const SizedBox(height: 6),
                Text('Flexible 3-piece layout engineered with cloud-soft feather and high-density pocket cores.', style: sans(14.5, color: C.ink.withValues(alpha: 0.8), h: 1.4)),
                const SizedBox(height: 14),
                const Divider(color: C.border, height: 1),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('From', style: sans(12, color: C.muted)),
                      Text(inr(p.homePrice!), style: sans(26, w: 700)),
                    ]),
                  ),
                  BlackButton('Configure', height: 44, fontSize: 14, onTap: () => openProduct(context, p)),
                ]),
              ]),
            ),
          ]),
        ),
      );

  Widget _arrivals(AppState app) {
    const sw = [0xFF8C6E64, 0xFF5E7466, 0xFFB9693F, 0xFF343843];
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(color: const Color(0xFFE9E6E0), borderRadius: BorderRadius.circular(28), border: Border.all(color: C.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('NEW ARRIVALS', style: sans(12, w: 600, ls: 1.1, color: C.rust)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Text('Autumn Salon', style: sans(12, color: C.muted)),
          ),
        ]),
        const SizedBox(height: 10),
        Text('Tactile Velvet Textures', style: serif(26, w: 600)),
        const SizedBox(height: 8),
        Text('Explore 18 new muted mineral velvets and customizable modular depth options.', style: sans(16, color: C.ink.withValues(alpha: 0.78), h: 1.4)),
        const SizedBox(height: 16),
        Row(children: [
          for (var i = 0; i < sw.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Swatch(sw[i], size: 36, selected: swatch == i, onTap: () => setState(() => swatch = i)),
            ),
          Text('+14 fabrics', style: sans(12, color: C.muted)),
        ]),
        const SizedBox(height: 14),
        GestureDetector(
          onTap: () {
            app.setCategory('Sofas');
            app.setTab(1);
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: SizedBox(
              height: 142,
              child: Stack(fit: StackFit.expand, children: [
                Image.asset('assets/images/velvet.jpg', fit: BoxFit.cover),
                DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha: 0.28)]))),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 16, 18),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Expanded(
                      child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Custom Dimensions', style: sans(11, color: Colors.white.withValues(alpha: 0.8))),
                        Text('Tailored Seating', style: serif(21, w: 500, color: Colors.white)),
                      ]),
                    ),
                    Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
                      child: Text('Discover', style: sans(15, w: 600)),
                    ),
                  ]),
                ),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
