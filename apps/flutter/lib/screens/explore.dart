import 'package:flutter/material.dart';
import '../data.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'filter_sheet.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});
  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final ctrl = TextEditingController();
  static const sorts = ['Popularity', 'Price: Low to High', 'Price: High to Low', 'Top Rated'];

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final items = app.filtered();
    final hasFilters = app.materials.isNotEmpty || app.seating.isNotEmpty || app.maxPrice != 80000;
    final catTitle = app.category == 'Sofas' ? 'All Sofas' : 'All ${app.category}';
    return SafeArea(
      bottom: false,
      child: Column(children: [
        TopBar(
          leading: IconTap(Icons.menu, onTap: () => app.scaffoldKey.currentState?.openDrawer()),
          trailing: BagIcon(dot: app.cartCount > 0, onTap: () => app.setTab(3)),
        ),
        Expanded(
          child: ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [
            Container(
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(30), border: Border.all(color: C.border)),
              child: Row(children: [
                const Icon(Icons.search, color: C.muted, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: ctrl,
                    onChanged: app.setQuery,
                    style: sans(15.5),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: 'Search by silhouette, bouclé, linen...',
                      hintStyle: sans(15.5, color: C.muted),
                    ),
                  ),
                ),
                if (ctrl.text.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      ctrl.clear();
                      app.setQuery('');
                    },
                    child: const Icon(Icons.close, size: 20, color: C.muted),
                  )
                else
                  const Icon(Icons.mic_none, size: 22, color: C.muted),
              ]),
            ),
            const SizedBox(height: 22),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(catTitle, style: serif(24, w: 600)),
                  const SizedBox(height: 2),
                  Text('${items.length} crafted pieces', style: sans(14.5, color: C.muted)),
                ]),
              ),
              PopupMenuButton<String>(
                onSelected: app.setSort,
                color: C.bg,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                itemBuilder: (_) => [
                  for (final s in sorts)
                    PopupMenuItem(value: s, child: Text(s, style: sans(14.5, w: s == app.sort ? 700 : 400))),
                ],
                child: Container(
                  height: 42,
                  padding: const EdgeInsets.only(left: 18, right: 12),
                  decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: C.border)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(app.sort.startsWith('Price') ? app.sort.replaceFirst('Price: ', '') : app.sort, style: sans(15, w: 500)),
                    const SizedBox(width: 6),
                    const Icon(Icons.keyboard_arrow_down, size: 20),
                  ]),
                ),
              ),
            ]),
            const SizedBox(height: 16),
            SizedBox(
              height: 46,
              child: ListView(scrollDirection: Axis.horizontal, children: [
                GestureDetector(
                  onTap: () => showFilterSheet(context),
                  child: Container(
                    height: 46,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(color: C.ink, borderRadius: BorderRadius.circular(24)),
                    child: Row(children: [
                      const Icon(Icons.tune, color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text('Filters', style: sans(15, w: 600, color: Colors.white)),
                      if (hasFilters) ...[
                        const SizedBox(width: 8),
                        Container(width: 8, height: 8, decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle)),
                      ],
                    ]),
                  ),
                ),
                for (final c in const ['Sofas', 'Sectionals', 'Recliners', 'Modular'])
                  GestureDetector(
                    onTap: () => app.setCategory(c),
                    child: Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      margin: const EdgeInsets.only(right: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: app.category == c ? const Color(0xFF2A2724) : C.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: app.category == c ? const Color(0xFF2A2724) : C.border),
                      ),
                      child: Text(c, style: sans(15, w: 500, color: app.category == c ? Colors.white : C.ink)),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => showFilterSheet(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(color: C.surface, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(3)),
                child: Row(children: [
                  Container(width: 38, height: 38, decoration: const BoxDecoration(color: C.surface2, shape: BoxShape.circle), child: const Icon(Icons.filter_list, size: 18, color: C.muted)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Filter by Price, Colour, Type', style: sans(15, w: 500)),
                      Text('Custom specs available', style: sans(14, color: C.muted)),
                    ]),
                  ),
                  const Icon(Icons.chevron_right, color: C.muted, size: 20),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: Column(children: [
                  const Icon(Icons.search_off, size: 44, color: C.muted),
                  const SizedBox(height: 12),
                  Text('No pieces match', style: serif(22)),
                  const SizedBox(height: 6),
                  Text('Try widening your filters or clearing the search.', style: sans(14.5, color: C.muted), textAlign: TextAlign.center),
                  const SizedBox(height: 18),
                  BlackButton('Reset filters', onTap: () {
                    ctrl.clear();
                    app.setQuery('');
                    app.resetFilters();
                    app.setCategory('Sofas');
                  }),
                ]),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, mainAxisExtent: 318),
                itemCount: items.length,
                itemBuilder: (_, i) => _ProductCard(items[i]),
              ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
              decoration: BoxDecoration(color: const Color(0xFFE9E6E0), border: Border.all(color: C.border), borderRadius: BorderRadius.circular(3)),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Need custom dimensions?', style: serif(19, w: 600)),
                    const SizedBox(height: 2),
                    Text('Book a complimentary atelier visit', style: sans(14, color: C.muted)),
                  ]),
                ),
                const SizedBox(width: 10),
                BlackButton('Consult', height: 44, onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Thanks! Our atelier will reach out to schedule your visit.')));
                }),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product p;
  const _ProductCard(this.p);
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => openProduct(context, p),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: C.surface, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(3)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              height: 153,
              child: Stack(children: [
                Positioned.fill(child: Photo(p.image, radius: 2)),
                Positioned(right: 8, top: 8, child: HeartButton(p.id, size: 32)),
                Positioned(
                  left: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(12)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Container(width: 6, height: 6, decoration: BoxDecoration(color: p.listChip.contains('Colour') ? C.rust : C.muted, shape: BoxShape.circle)),
                      const SizedBox(width: 6),
                      Text(p.listChip, style: sans(11.5, w: 500)),
                    ]),
                  ),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 12, 2, 0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.star, size: 14, color: C.rust),
                  const SizedBox(width: 4),
                  Text(p.rating.toStringAsFixed(1), style: sans(13, w: 600)),
                  const SizedBox(width: 4),
                  Text('(${p.reviews})', style: sans(13, color: C.muted)),
                ]),
                const SizedBox(height: 6),
                FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text(p.name, style: serif(19, w: 600))),
                const SizedBox(height: 2),
                Text(p.listSub, style: sans(13.5, color: C.muted), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 10),
                const Divider(color: C.border, height: 1),
                const SizedBox(height: 10),
                Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Starting', style: sans(12, color: C.muted)),
                      FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text(inr(p.base), style: sans(17, w: 700))),
                    ]),
                  ),
                  const SizedBox(width: 6),
                  BlackButton('View', height: 38, fontSize: 14, padding: const EdgeInsets.symmetric(horizontal: 18), onTap: () => openProduct(context, p)),
                ]),
              ]),
            ),
          ]),
        ),
      );
}
