import 'package:flutter/material.dart';
import 'data.dart';
import 'state.dart';
import 'theme.dart';

class Photo extends StatelessWidget {
  final String asset;
  final double? radius;
  final BorderRadius? borderRadius;
  final double? width, height;
  final Alignment alignment;
  const Photo(this.asset, {super.key, this.radius, this.borderRadius, this.width, this.height, this.alignment = Alignment.center});
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(radius ?? 0),
        child: Image.asset(asset,
            width: width, height: height, fit: BoxFit.cover, alignment: alignment, filterQuality: FilterQuality.medium),
      );
}

class Logo extends StatelessWidget {
  const Logo({super.key});
  @override
  Widget build(BuildContext context) => Text('SOFALIVING', style: serif(22, w: 600, ls: 2.4));
}

/// Flat top bar used by the main tabs: [leading] logo/title [trailing]
class TopBar extends StatelessWidget {
  final Widget leading;
  final Widget? title;
  final Widget trailing;
  const TopBar({super.key, required this.leading, this.title, required this.trailing});
  @override
  Widget build(BuildContext context) => Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: const BoxDecoration(color: C.bg, border: Border(bottom: BorderSide(color: C.border, width: 0.8))),
        child: Row(children: [
          SizedBox(width: 56, child: Align(alignment: Alignment.centerLeft, child: leading)),
          Expanded(child: Center(child: title ?? const Logo())),
          SizedBox(width: 56, child: Align(alignment: Alignment.centerRight, child: trailing)),
        ]),
      );
}

class IconTap extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color color;
  const IconTap(this.icon, {super.key, this.onTap, this.size = 24, this.color = C.ink});
  @override
  Widget build(BuildContext context) => InkResponse(
        onTap: onTap,
        radius: 22,
        child: Padding(padding: const EdgeInsets.all(4), child: Icon(icon, size: size, color: color)),
      );
}

class BagIcon extends StatelessWidget {
  final bool dot;
  final VoidCallback? onTap;
  const BagIcon({super.key, this.dot = true, this.onTap});
  @override
  Widget build(BuildContext context) => InkResponse(
        onTap: onTap,
        radius: 22,
        child: Stack(clipBehavior: Clip.none, children: [
          const Padding(padding: EdgeInsets.all(4), child: Icon(Icons.shopping_bag_outlined, size: 24)),
          if (dot)
            Positioned(
                right: 3, top: 2, child: Container(width: 9, height: 9, decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle))),
        ]),
      );
}

class BlackButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final IconData? trailing;
  final double height;
  final double? width;
  final double fontSize;
  final EdgeInsets padding;
  final Widget? child;
  const BlackButton(this.label,
      {super.key, this.onTap, this.icon, this.trailing, this.height = 44, this.width, this.fontSize = 14, this.padding = const EdgeInsets.symmetric(horizontal: 20), this.child});
  @override
  Widget build(BuildContext context) => Material(
        color: C.ink,
        borderRadius: BorderRadius.circular(height / 2),
        child: InkWell(
          borderRadius: BorderRadius.circular(height / 2),
          onTap: onTap,
          child: Container(
            height: height,
            width: width,
            padding: padding,
            alignment: Alignment.center,
            child: child ??
                Row(mainAxisSize: MainAxisSize.min, children: [
                  if (icon != null) ...[Icon(icon, color: Colors.white, size: fontSize + 4), const SizedBox(width: 8)],
                  Flexible(child: Text(label, textAlign: TextAlign.center, style: sans(fontSize, w: 600, color: Colors.white))),
                  if (trailing != null) ...[const SizedBox(width: 8), Icon(trailing, color: Colors.white, size: fontSize + 4)],
                ]),
          ),
        ),
      );
}

class HeartButton extends StatelessWidget {
  final String id;
  final double size;
  const HeartButton(this.id, {super.key, this.size = 34});
  @override
  Widget build(BuildContext context) {
    final on = context.app.isWished(id);
    return GestureDetector(
      onTap: () {
        final app = context.appRead;
        app.toggleWish(id);
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(app.isWished(id) ? 'Saved to your wishlist' : 'Removed from your wishlist'),
        ));
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.92), shape: BoxShape.circle),
        child: Icon(on ? Icons.favorite : Icons.favorite_border, size: size * 0.5, color: on ? C.rust : C.ink),
      ),
    );
  }
}

class RatingChip extends StatelessWidget {
  final double rating;
  const RatingChip(this.rating, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.88), borderRadius: BorderRadius.circular(12)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.star, size: 12, color: C.rust),
          const SizedBox(width: 3),
          Text(rating.toStringAsFixed(1), style: sans(11, w: 600)),
        ]),
      );
}

class Chip2 extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;
  final double size;
  final FontWeight? weight;
  const Chip2(this.text, {super.key, this.bg = C.rustSoft, this.fg = C.rust, this.size = 11, this.weight});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
        child: Text(text, style: sans(size, w: 600, color: fg)),
      );
}

class SectionCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final double radius;
  final EdgeInsets margin;
  const SectionCard({super.key, required this.child, this.padding = const EdgeInsets.all(18), this.color = C.surface, this.radius = 14, this.margin = EdgeInsets.zero});
  @override
  Widget build(BuildContext context) => Container(
        margin: margin,
        padding: padding,
        decoration: cardBox(radius: radius, color: color),
        child: child,
      );
}

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.app;
    Widget item(int i, IconData off, IconData on, String label, {int badge = 0}) {
      final active = app.tab == i;
      Widget icon;
      if (i == 1 && active) {
        icon = Container(
            width: 26, height: 26, decoration: const BoxDecoration(color: C.ink, shape: BoxShape.circle), child: const Icon(Icons.explore, size: 16, color: Colors.white));
      } else {
        icon = Icon(active ? on : off, size: 26, color: C.ink);
      }
      return Expanded(
        child: InkWell(
          onTap: () => app.setTab(i),
          child: Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 10),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Stack(clipBehavior: Clip.none, children: [
                icon,
                if (badge > 0)
                  Positioned(
                    right: -8,
                    top: -6,
                    child: Container(
                      width: 17,
                      height: 17,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(color: C.rust, shape: BoxShape.circle),
                      child: Text('$badge', style: sans(10, w: 700, color: Colors.white)),
                    ),
                  ),
              ]),
              const SizedBox(height: 4),
              Text(label, style: sans(12, w: active ? 700 : 500, color: active ? C.ink : C.muted)),
              const SizedBox(height: 4),
              Container(width: 4, height: 4, decoration: BoxDecoration(color: active ? C.rust : Colors.transparent, shape: BoxShape.circle)),
            ]),
          ),
        ),
      );
    }

    return Container(
      decoration: const BoxDecoration(color: C.bg, border: Border(top: BorderSide(color: C.border, width: 0.8))),
      child: SafeArea(
        top: false,
        child: Row(children: [
          item(0, Icons.weekend_outlined, Icons.weekend, 'Home'),
          item(1, Icons.explore_outlined, Icons.explore, 'Explore'),
          item(2, Icons.favorite_border, Icons.favorite, 'Wishlist', badge: app.wishlist.length),
          item(3, Icons.shopping_bag_outlined, Icons.shopping_bag, 'Cart', badge: app.cartCount),
        ]),
      ),
    );
  }
}

class Swatch extends StatelessWidget {
  final int rgb;
  final bool selected;
  final double size;
  final VoidCallback? onTap;
  const Swatch(this.rgb, {super.key, this.selected = false, this.size = 52, this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: size + 14,
          height: size + 14,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: selected ? C.ink : Colors.transparent, width: 2)),
          child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(color: Color(rgb), shape: BoxShape.circle, border: Border.all(color: Colors.black.withValues(alpha: 0.06)))),
        ),
      );
}

class QtyStepper extends StatelessWidget {
  final int qty;
  final ValueChanged<int> onChanged;
  final bool big;
  const QtyStepper({super.key, required this.qty, required this.onChanged, this.big = false});
  @override
  Widget build(BuildContext context) {
    final d = big ? 38.0 : 30.0;
    Widget btn(IconData i, VoidCallback f) => GestureDetector(
          onTap: f,
          child: Container(
              width: d, height: d, decoration: BoxDecoration(color: big ? C.surface2 : Colors.transparent, shape: BoxShape.circle), child: Icon(i, size: big ? 20 : 18)),
        );
    return Container(
      padding: EdgeInsets.all(big ? 6 : 3),
      decoration: BoxDecoration(color: big ? Colors.white : C.surface, borderRadius: BorderRadius.circular(40), border: Border.all(color: C.border)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        btn(Icons.remove, () => onChanged(qty - 1)),
        SizedBox(width: big ? 46 : 36, child: Center(child: Text('$qty', style: sans(big ? 18 : 15, w: 600)))),
        btn(Icons.add, () => onChanged(qty + 1)),
      ]),
    );
  }
}

/// Opens the product detail screen.
void openProduct(BuildContext context, Product p) {
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductRouteBuilder(p)));
}

// Replaced in main wiring to avoid a circular import.
Widget Function(Product) productScreenBuilder = (p) => const SizedBox();

class ProductRouteBuilder extends StatelessWidget {
  final Product p;
  const ProductRouteBuilder(this.p, {super.key});
  @override
  Widget build(BuildContext context) => productScreenBuilder(p);
}
