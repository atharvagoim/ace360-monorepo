class ConfigOpt {
  final String label;
  final int delta;
  const ConfigOpt(this.label, this.delta);
  String get sub => delta == 0 ? 'Base' : '+₹${_fmt(delta)}';
}

String _fmt(int v) {
  final s = v.toString();
  if (s.length <= 3) return s;
  final last3 = s.substring(s.length - 3);
  var rest = s.substring(0, s.length - 3);
  final parts = <String>[];
  while (rest.length > 2) {
    parts.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) parts.insert(0, rest);
  return '${parts.join(',')},$last3';
}

class FabricOpt {
  final String label;
  final String cartName;
  final String chip;
  final int delta;
  const FabricOpt(this.label, this.cartName, this.chip, this.delta);
}

const fabricOpts = [
  FabricOpt('Linen', 'Belgian Linen', 'Pure Linen', 0),
  FabricOpt('Velvet', 'Velvet', 'Velvet', 3500),
  FabricOpt('Leatherette', 'Leatherette', 'Leatherette', 5500),
];

class ColorOpt {
  final String name;
  final int rgb;
  const ColorOpt(this.name, this.rgb);
}

const colorOpts = [
  ColorOpt('Warm Beige', 0xFFE8DFD0),
  ColorOpt('Dusk Blue', 0xFF6B7B96),
  ColorOpt('Midnight Navy', 0xFF254463),
  ColorOpt('Forest Green', 0xFF4A6B4F),
];

class Product {
  final String id;
  final String name;
  final String detailTitle;
  final String tagline; // home card caption
  final String listSub; // listing caption
  final String category; // Sofas | Sectionals | Recliners | Modular
  final int base; // listing "starting" price
  final int? homePrice;
  final int? homeOld;
  final String? homeBadge;
  final double rating;
  final int reviews;
  final String listChip; // "4 Colours"
  final String image; // listing / home image
  final List<String> gallery;
  final String description;
  final List<ConfigOpt> configs;
  final int defaultConfig;
  final int markup;
  final Set<String> materials;
  final Set<String> seating;
  final int popularity;
  // wishlist metadata
  final String wishSub;
  final String wishFabric;
  final int wishFabricColor;
  final String wishTag;
  final int wishPrice;
  final String wishImage;
  final String cartImage;
  final String wishColor;
  final String wishSize;
  final int wishFabricIdx;

  const Product({
    required this.id,
    required this.name,
    required this.detailTitle,
    required this.tagline,
    required this.listSub,
    required this.category,
    required this.base,
    this.homePrice,
    this.homeOld,
    this.homeBadge,
    required this.rating,
    required this.reviews,
    required this.listChip,
    required this.image,
    required this.gallery,
    required this.description,
    required this.configs,
    required this.defaultConfig,
    required this.markup,
    required this.materials,
    required this.seating,
    required this.popularity,
    required this.wishSub,
    required this.wishFabric,
    required this.wishFabricColor,
    required this.wishTag,
    required this.wishPrice,
    required this.wishImage,
    required this.cartImage,
    required this.wishColor,
    required this.wishSize,
    required this.wishFabricIdx,
  });
}

const _desc =
    'Sculptural silhouette meets cloud-soft ergonomics. Hand-crafted solid teak frame paired with high-resilience foam and customizable Belgian upholstery.';

const standardConfigs = [ConfigOpt('2 Seater', 0), ConfigOpt('3 Seater', 5500), ConfigOpt('L Shape', 16000)];

const catalog = <Product>[
  Product(
    id: 'luna',
    name: 'Luna Sofa',
    detailTitle: 'Luna Bespoke Sofa',
    tagline: 'Ivory Bouclé',
    listSub: 'Bouclé Craft',
    category: 'Sofas',
    base: 42999,
    homePrice: 42999,
    homeOld: 48000,
    rating: 4.9,
    reviews: 128,
    listChip: '4 Colours',
    image: 'assets/images/luna_cream.jpg',
    gallery: [
      'assets/images/detail_beige.jpg',
      'assets/images/luna.jpg',
      'assets/images/luna_cream.jpg',
      'assets/images/conf_luna.jpg',
    ],
    description: _desc,
    configs: standardConfigs,
    defaultConfig: 1,
    markup: 6500,
    materials: {'Bouclé', 'Linen'},
    seating: {'2-Seater', '3-Seater', 'L-Shape'},
    popularity: 100,
    wishSub: 'Custom 3 Seater • Warm Beige',
    wishFabric: 'Bouclé Fabric',
    wishFabricColor: 0xFFE3DED4,
    wishTag: 'IN STOCK',
    wishPrice: 48499,
    wishImage: 'assets/images/wish_luna.jpg',
    cartImage: 'assets/images/cart_luna.jpg',
    wishColor: 'Warm Beige',
    wishSize: '3 Seater',
    wishFabricIdx: 0,
  ),
  Product(
    id: 'kanso',
    name: 'Kanso Sectional',
    detailTitle: 'Kanso Bespoke Sectional',
    tagline: 'Brushed Taupe Linen',
    listSub: 'L-Shape Form',
    category: 'Sectionals',
    base: 68499,
    homePrice: 64500,
    homeBadge: 'Bespoke',
    rating: 4.8,
    reviews: 94,
    listChip: '3 Fabrics',
    image: 'assets/images/kanso_dark.jpg',
    gallery: [
      'assets/images/kanso_dark.jpg',
      'assets/images/kanso_taupe.jpg',
      'assets/images/kanso_slate.jpg',
      'assets/images/kanso_sand.jpg',
    ],
    description: _desc,
    configs: [ConfigOpt('L Shape', 0), ConfigOpt('Corner Chaise', 9000), ConfigOpt('U Shape', 22000)],
    defaultConfig: 0,
    markup: 8500,
    materials: {'Linen', 'Velvet', 'Slate'},
    seating: {'L-Shape', 'Ottoman & Modular'},
    popularity: 90,
    wishSub: 'Sand Linen • L-Shape Modular',
    wishFabric: 'Belgian Raw Linen',
    wishFabricColor: 0xFFE3DED4,
    wishTag: 'Made to Order',
    wishPrice: 68499,
    wishImage: 'assets/images/kanso_sand.jpg',
    cartImage: 'assets/images/kanso_slate.jpg',
    wishColor: 'Sand Linen',
    wishSize: 'L Shape',
    wishFabricIdx: 0,
  ),
  Product(
    id: 'astrid',
    name: 'Astrid Cloud Sofa',
    detailTitle: 'Astrid Cloud Sofa',
    tagline: 'Feather Softness',
    listSub: 'Feather Softness',
    category: 'Sofas',
    base: 54999,
    rating: 5.0,
    reviews: 56,
    listChip: '5 Colours',
    image: 'assets/images/astrid_portrait.jpg',
    gallery: [
      'assets/images/astrid_portrait.jpg',
      'assets/images/luna.jpg',
      'assets/images/hero.jpg',
      'assets/images/luna_cream.jpg',
    ],
    description: _desc,
    configs: standardConfigs,
    defaultConfig: 1,
    markup: 7000,
    materials: {'Bouclé', 'Linen'},
    seating: {'2-Seater', '3-Seater'},
    popularity: 80,
    wishSub: 'Custom 3 Seater • Warm Beige',
    wishFabric: 'Bouclé Fabric',
    wishFabricColor: 0xFFE3DED4,
    wishTag: 'IN STOCK',
    wishPrice: 54999,
    wishImage: 'assets/images/astrid_portrait.jpg',
    cartImage: 'assets/images/astrid_portrait.jpg',
    wishColor: 'Warm Beige',
    wishSize: '3 Seater',
    wishFabricIdx: 0,
  ),
  Product(
    id: 'kyoto',
    name: 'Kyoto Low Seater',
    detailTitle: 'Kyoto Low Seater',
    tagline: 'Walnut Accent',
    listSub: 'Walnut Accent',
    category: 'Sofas',
    base: 38999,
    rating: 4.7,
    reviews: 82,
    listChip: '4 Colours',
    image: 'assets/images/kyoto.jpg',
    gallery: [
      'assets/images/kyoto.jpg',
      'assets/images/luna_cream.jpg',
      'assets/images/kanso_taupe.jpg',
      'assets/images/luna.jpg',
    ],
    description: _desc,
    configs: standardConfigs,
    defaultConfig: 0,
    markup: 5000,
    materials: {'Linen', 'Slate'},
    seating: {'2-Seater'},
    popularity: 70,
    wishSub: 'Custom 2 Seater • Warm Beige',
    wishFabric: 'Belgian Linen',
    wishFabricColor: 0xFFE3DED4,
    wishTag: 'IN STOCK',
    wishPrice: 38999,
    wishImage: 'assets/images/kyoto.jpg',
    cartImage: 'assets/images/kyoto.jpg',
    wishColor: 'Warm Beige',
    wishSize: '2 Seater',
    wishFabricIdx: 0,
  ),
  Product(
    id: 'oslo',
    name: 'Oslo Modular',
    detailTitle: 'Oslo Modular',
    tagline: 'Modular Config',
    listSub: 'Cloud-soft Modular',
    category: 'Modular',
    base: 52000,
    homePrice: 52000,
    rating: 4.9,
    reviews: 71,
    listChip: '4 Colours',
    image: 'assets/images/oslo.jpg',
    gallery: [
      'assets/images/oslo.jpg',
      'assets/images/kanso_taupe.jpg',
      'assets/images/astrid.jpg',
      'assets/images/conf_kanso.jpg',
    ],
    description:
        'Flexible 3-piece layout engineered with cloud-soft feather and high-density pocket cores.',
    configs: [ConfigOpt('3 Piece', 0), ConfigOpt('4 Piece', 12000), ConfigOpt('5 Piece', 24000)],
    defaultConfig: 0,
    markup: 6000,
    materials: {'Velvet', 'Linen'},
    seating: {'3-Seater', 'Ottoman & Modular'},
    popularity: 85,
    wishSub: 'Custom 3 Piece • Warm Beige',
    wishFabric: 'Belgian Linen',
    wishFabricColor: 0xFFE3DED4,
    wishTag: 'Made to Order',
    wishPrice: 52000,
    wishImage: 'assets/images/oslo.jpg',
    cartImage: 'assets/images/oslo.jpg',
    wishColor: 'Warm Beige',
    wishSize: '3 Piece',
    wishFabricIdx: 0,
  ),
  Product(
    id: 'aurelia',
    name: 'Aurelia Curved Sectional',
    detailTitle: 'Aurelia Curved Sectional',
    tagline: 'Curved Modular',
    listSub: 'Curved Modular',
    category: 'Sectionals',
    base: 79000,
    rating: 4.9,
    reviews: 43,
    listChip: '3 Fabrics',
    image: 'assets/images/astrid.jpg',
    gallery: [
      'assets/images/astrid.jpg',
      'assets/images/oslo.jpg',
      'assets/images/kanso_taupe.jpg',
      'assets/images/hero.jpg',
    ],
    description: _desc,
    configs: [ConfigOpt('L Shape', 0), ConfigOpt('U Shape', 18000), ConfigOpt('Curved', 26000)],
    defaultConfig: 0,
    markup: 9000,
    materials: {'Bouclé', 'Linen'},
    seating: {'L-Shape', 'Ottoman & Modular'},
    popularity: 60,
    wishSub: 'Warm Beige • L-Shape Modular',
    wishFabric: 'Bouclé Fabric',
    wishFabricColor: 0xFFE3DED4,
    wishTag: 'Made to Order',
    wishPrice: 79000,
    wishImage: 'assets/images/astrid.jpg',
    cartImage: 'assets/images/astrid.jpg',
    wishColor: 'Warm Beige',
    wishSize: 'L Shape',
    wishFabricIdx: 0,
  ),
  Product(
    id: 'haven',
    name: 'Haven Velvet Accent Chair',
    detailTitle: 'Haven Velvet Accent Chair',
    tagline: 'Matte Velvet',
    listSub: 'Single Armchair',
    category: 'Recliners',
    base: 24999,
    rating: 4.6,
    reviews: 64,
    listChip: '4 Colours',
    image: 'assets/images/haven.jpg',
    gallery: [
      'assets/images/haven.jpg',
      'assets/images/haven.jpg',
      'assets/images/haven.jpg',
      'assets/images/haven.jpg',
    ],
    description:
        'A compact lounge armchair with a sculpted back, matte velvet upholstery and slim blackened-steel legs.',
    configs: [ConfigOpt('Armchair', 0), ConfigOpt('Armchair + Ottoman', 7500)],
    defaultConfig: 0,
    markup: 3000,
    materials: {'Velvet'},
    seating: {'2-Seater'},
    popularity: 55,
    wishSub: 'Olive Green • Single Armchair',
    wishFabric: 'Matte Velvet',
    wishFabricColor: 0xFF55664A,
    wishTag: 'IN STOCK',
    wishPrice: 24999,
    wishImage: 'assets/images/haven.jpg',
    cartImage: 'assets/images/haven.jpg',
    wishColor: 'Olive Green',
    wishSize: 'Armchair',
    wishFabricIdx: 1,
  ),
];

Product productById(String id) => catalog.firstWhere((p) => p.id == id);
