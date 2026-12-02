import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/cart.dart';
import 'screens/explore.dart';
import 'screens/home.dart';
import 'screens/product_detail.dart';
import 'screens/wishlist.dart';
import 'state.dart';
import 'theme.dart';
import 'widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark));
  productScreenBuilder = (p) => ProductDetailPage(p);
  runApp(const SofaLivingApp());
}

class SofaLivingApp extends StatefulWidget {
  const SofaLivingApp({super.key});
  @override
  State<SofaLivingApp> createState() => _SofaLivingAppState();
}

class _SofaLivingAppState extends State<SofaLivingApp> {
  final state = AppState();

  @override
  Widget build(BuildContext context) => AppScope(
        state: state,
        child: MaterialApp(
          title: 'SofaLiving',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(0.92 * MediaQuery.of(context).textScaler.scale(1).clamp(1.0, 1.3))),
            child: ColoredBox(
            color: const Color(0xFFEDEAE4),
            child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480), child: ClipRect(child: child))),
          )),
          home: const Shell(),
        ),
      );
}

class Shell extends StatelessWidget {
  const Shell({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.app;
    return Scaffold(
      key: app.scaffoldKey,
      backgroundColor: C.bg,
      drawer: const _AppDrawer(),
      body: IndexedStack(index: app.tab, children: const [HomePage(), ExplorePage(), WishlistPage(), CartPage()]),
      bottomNavigationBar: const BottomNav(),
    );
  }
}

class _AppDrawer extends StatelessWidget {
  const _AppDrawer();
  @override
  Widget build(BuildContext context) {
    final app = context.appRead;
    Widget tile(IconData i, String t, VoidCallback f) => ListTile(
          leading: Icon(i, color: C.ink),
          title: Text(t, style: sans(16, w: 500)),
          onTap: () {
            Navigator.pop(context);
            f();
          },
        );
    return Drawer(
      backgroundColor: C.bg,
      child: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.fromLTRB(24, 24, 24, 16), child: Text('SOFALIVING', style: serif(24, ls: 2.4))),
          const Divider(color: C.border),
          tile(Icons.weekend_outlined, 'Home', () => app.setTab(0)),
          tile(Icons.explore_outlined, 'Explore Collection', () {
            app.setCategory('Sofas');
            app.setTab(1);
          }),
          tile(Icons.favorite_border, 'Wishlist', () => app.setTab(2)),
          tile(Icons.shopping_bag_outlined, 'Shopping Bag', () => app.setTab(3)),
        ]),
      ),
    );
  }
}
