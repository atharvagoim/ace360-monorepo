import 'package:flutter/material.dart';
import 'data.dart';

class CartItem {
  final Product product;
  String color;
  int fabricIdx;
  String size;
  int qty;
  int unit;
  CartItem({
    required this.product,
    required this.color,
    required this.fabricIdx,
    required this.size,
    required this.unit,
    this.qty = 1,
  });
  FabricOpt get fabric => fabricOpts[fabricIdx];
  int get line => unit * qty;
  bool sameAs(CartItem o) =>
      o.product.id == product.id && o.color == color && o.fabricIdx == fabricIdx && o.size == size;
}

class Order {
  final String ref;
  final List<CartItem> items;
  final int subtotal;
  final int shipping;
  final int discount;
  final int total;
  final String name;
  final String phone;
  final String address;
  final String payment;
  final String paymentRef;
  Order({
    required this.ref,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.discount,
    required this.total,
    required this.name,
    required this.phone,
    required this.address,
    required this.payment,
    required this.paymentRef,
  });
}

class AppState extends ChangeNotifier {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  int tab = 0;
  void setTab(int i) {
    tab = i;
    notifyListeners();
  }

  // ---- wishlist
  final List<String> wishlist = ['luna', 'kanso', 'haven'];
  bool isWished(String id) => wishlist.contains(id);
  void toggleWish(String id) {
    isWished(id) ? wishlist.remove(id) : wishlist.add(id);
    notifyListeners();
  }

  void clearWishlist() {
    wishlist.clear();
    notifyListeners();
  }

  // The "Toggle Empty State View" preview switch on the wishlist screen.
  bool forceEmptyPreview = false;
  void toggleEmptyPreview() {
    forceEmptyPreview = !forceEmptyPreview;
    notifyListeners();
  }

  // ---- cart
  late final List<CartItem> cart = [
    CartItem(product: productById('luna'), color: 'Warm Beige', fabricIdx: 0, size: '3 Seater', unit: 48499),
    CartItem(product: productById('kanso'), color: 'Slate Grey', fabricIdx: 1, size: 'L Shape', unit: 71999),
  ];
  int get cartCount => cart.fold(0, (a, b) => a + b.qty);
  int get cartLines => cart.length;

  void addToCart(CartItem item) {
    final existing = cart.where((c) => c.sameAs(item));
    if (existing.isNotEmpty) {
      existing.first.qty += item.qty;
    } else {
      cart.add(item);
    }
    notifyListeners();
  }

  void moveToCart(String id) {
    final p = productById(id);
    addToCart(CartItem(
      product: p,
      color: p.wishColor,
      fabricIdx: p.wishFabricIdx,
      size: p.wishSize,
      unit: p.wishPrice,
    ));
    wishlist.remove(id);
    notifyListeners();
  }

  void moveAllToCart() {
    for (final id in List<String>.from(wishlist)) {
      moveToCart(id);
    }
  }

  void setQty(CartItem c, int q) {
    if (q < 1) return;
    c.qty = q;
    notifyListeners();
  }

  void removeFromCart(CartItem c) {
    cart.remove(c);
    notifyListeners();
  }

  // ---- promo
  String? promo = 'SOFAFIRST';
  String? applyPromo(String code) {
    if (code.trim().toUpperCase() == 'SOFAFIRST') {
      if (subtotal < 10000) return 'Add items worth ₹10,000+ to use this code';
      promo = 'SOFAFIRST';
      notifyListeners();
      return null;
    }
    return 'That code isn’t valid';
  }

  void removePromo() {
    promo = null;
    notifyListeners();
  }

  int get subtotal => cart.fold(0, (a, b) => a + b.line);
  int get shippingFee => (subtotal == 0 || subtotal >= 50000) ? 0 : 2999;
  int get discount => (promo != null && subtotal >= 10000) ? 5000 : 0;
  int get total => subtotal + shippingFee - discount;

  // ---- order
  Order? lastOrder;
  int _orderSeq = 892401;
  Order placeOrder({
    required String name,
    required String phone,
    required String address,
    required String payment,
    required String paymentRef,
  }) {
    final o = Order(
      ref: 'SL-${_orderSeq++}',
      items: cart.map((c) => CartItem(
            product: c.product,
            color: c.color,
            fabricIdx: c.fabricIdx,
            size: c.size,
            unit: c.unit,
            qty: c.qty,
          )).toList(),
      subtotal: subtotal,
      shipping: shippingFee,
      discount: discount,
      total: total,
      name: name,
      phone: phone,
      address: address,
      payment: payment,
      paymentRef: paymentRef,
    );
    lastOrder = o;
    cart.clear();
    promo = null;
    notifyListeners();
    return o;
  }

  // ---- explore / filters
  String query = '';
  String category = 'Sofas'; // 'Sofas' = every sofa-family piece
  String sort = 'Popularity';
  double maxPrice = 80000;
  Set<String> materials = {};
  Set<String> seating = {};

  void setQuery(String q) {
    query = q;
    notifyListeners();
  }

  void setCategory(String c) {
    category = c;
    notifyListeners();
  }

  void setSort(String s) {
    sort = s;
    notifyListeners();
  }

  void applyFilters(double price, Set<String> mats, Set<String> seats) {
    maxPrice = price;
    materials = Set.of(mats);
    seating = Set.of(seats);
    notifyListeners();
  }

  void resetFilters() {
    maxPrice = 80000;
    materials = {};
    seating = {};
    notifyListeners();
  }

  List<Product> filtered({double? price, Set<String>? mats, Set<String>? seats, bool useCategory = true}) {
    final mp = price ?? maxPrice;
    final ms = mats ?? materials;
    final ss = seats ?? seating;
    final q = query.trim().toLowerCase();
    final list = catalog.where((p) {
      if (useCategory && category != 'Sofas' && p.category != category) return false;
      if (p.base > mp) return false;
      if (ms.isNotEmpty && ms.intersection(p.materials).isEmpty) return false;
      if (ss.isNotEmpty && ss.intersection(p.seating).isEmpty) return false;
      if (q.isNotEmpty) {
        final hay = '${p.name} ${p.tagline} ${p.listSub} ${p.category} ${p.materials.join(' ')}'.toLowerCase();
        if (!hay.contains(q)) return false;
      }
      return true;
    }).toList();
    switch (sort) {
      case 'Price: Low to High':
        list.sort((a, b) => a.base.compareTo(b.base));
      case 'Price: High to Low':
        list.sort((a, b) => b.base.compareTo(a.base));
      case 'Top Rated':
        list.sort((a, b) => b.rating.compareTo(a.rating));
      default:
        list.sort((a, b) => b.popularity.compareTo(a.popularity));
    }
    return list;
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child}) : super(notifier: state);
  static AppState of(BuildContext c) => c.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
  static AppState read(BuildContext c) => c.getInheritedWidgetOfExactType<AppScope>()!.notifier!;
}

extension AppCtx on BuildContext {
  AppState get app => AppScope.of(this);
  AppState get appRead => AppScope.read(this);
}
