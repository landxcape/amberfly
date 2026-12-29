import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:material_ui/material_ui.dart';

/// Deterministic offline icon + tint mapping for category and account labels.
/// Supports explicit user-picked local icon keys while keeping name-based fallback.
class CategoryIconMap {
  const CategoryIconMap._();

  /// Curated vivid-pastel category color hexes (no leading `#`).
  static const List<String> pastelCategoryHexes = <String>[
    'F0A151',
    'F29B7B',
    'F4A992',
    'EBC85B',
    'F2B85E',
    'CEAC84',
    'E58FA1',
    'F0A6B8',
    'DC849C',
    'BC8DA8',
    '6DB88B',
    '67C4A4',
    '9DC267',
    '78ABA0',
    '5EBCB2',
    '6DAEE6',
    '5EA4CF',
    '8093E8',
    'A383DF',
    '7C90A6',
  ];

  /// Curated built-in rounded icons with stable `snake_case` local keys.
  static const List<({String key, IconData icon})> selectableIcons =
      <({String key, IconData icon})>[
    (key: 'restaurant', icon: Icons.restaurant_rounded),
    (key: 'local_cafe', icon: Icons.local_cafe_rounded),
    (key: 'shopping_cart', icon: Icons.shopping_cart_rounded),
    (key: 'shopping_bag', icon: Icons.shopping_bag_rounded),
    (key: 'home', icon: Icons.home_rounded),
    (key: 'directions_bike', icon: Icons.directions_bike_rounded),
    (key: 'directions_car', icon: Icons.directions_car_rounded),
    (key: 'flight', icon: Icons.flight_rounded),
    (key: 'local_gas_station', icon: Icons.local_gas_station_rounded),
    (key: 'favorite', icon: Icons.favorite_rounded),
    (key: 'fitness_center', icon: Icons.fitness_center_rounded),
    (key: 'medical_services', icon: Icons.medical_services_rounded),
    (key: 'receipt', icon: Icons.receipt_rounded),
    (key: 'bolt', icon: Icons.bolt_rounded),
    (key: 'wifi', icon: Icons.wifi_rounded),
    (key: 'smartphone', icon: Icons.smartphone_rounded),
    (key: 'checkroom', icon: Icons.checkroom_rounded),
    (key: 'card_giftcard', icon: Icons.card_giftcard_rounded),
    (key: 'savings', icon: Icons.savings_rounded),
    (key: 'payments', icon: Icons.payments_rounded),
    (key: 'trending_up', icon: Icons.trending_up_rounded),
    (key: 'credit_card', icon: Icons.credit_card_rounded),
    (key: 'account_balance', icon: Icons.account_balance_rounded),
    (key: 'movie', icon: Icons.movie_rounded),
    (key: 'music_note', icon: Icons.music_note_rounded),
    (key: 'sports_esports', icon: Icons.sports_esports_rounded),
    (key: 'school', icon: Icons.school_rounded),
    (key: 'menu_book', icon: Icons.menu_book_rounded),
    (key: 'pets', icon: Icons.pets_rounded),
    (key: 'child_care', icon: Icons.child_care_rounded),
    (key: 'people_alt', icon: Icons.people_alt_rounded),
    (key: 'work', icon: Icons.work_rounded),
  ];

  static final Map<String, IconData> _iconByKeyMap = <String, IconData>{
    for (final entry in selectableIcons) entry.key: entry.icon,
  };

  /// Returns the built-in [IconData] for a stable local [key], or `null` if unset/unknown.
  static IconData? iconByKey(String? key) {
    final normalized = key?.trim().toLowerCase();
    if (normalized == null || normalized.isEmpty) return null;
    return _iconByKeyMap[normalized];
  }

  static ({IconData icon, Color color}) resolve(
    String? name,
    AmberflyThemeExtension palette, {
    String? iconKey,
  }) {
    final resolved = _resolveByName(name, palette);
    final explicitIcon = iconByKey(iconKey);
    if (explicitIcon != null) {
      return (icon: explicitIcon, color: resolved.color);
    }
    return resolved;
  }

  static ({IconData icon, Color color}) _resolveByName(
    String? name,
    AmberflyThemeExtension palette,
  ) {
    final key = (name ?? '').trim().toLowerCase();
    if (key.isEmpty) {
      return (icon: Icons.label_outline_rounded, color: palette.textSecondary);
    }

    if (_matches(key, const ['food', 'dining', 'lunch', 'dinner', 'breakfast', 'khaja', 'restaurant'])) {
      return (icon: Icons.restaurant_rounded, color: palette.expense);
    }
    if (_matches(key, const ['coffee', 'tea', 'cafe', 'drink', 'social'])) {
      return (icon: Icons.local_cafe_rounded, color: palette.accent);
    }
    if (_matches(key, const ['grocer', 'market', 'mart', 'vegetable', 'veggie'])) {
      return (icon: Icons.shopping_cart_rounded, color: palette.transfer);
    }
    if (_matches(key, const ['rent', 'house', 'home', 'apartment', 'mortgage'])) {
      return (icon: Icons.home_rounded, color: palette.accent);
    }
    if (_matches(key, const ['bike', 'scooter', 'fuel', 'petrol', 'gas', 'transport', 'uber', 'taxi', 'bus', 'travel'])) {
      return (icon: Icons.directions_bike_rounded, color: palette.transfer);
    }
    if (_matches(key, const ['health', 'med', 'doctor', 'hospital', 'pharmacy', 'gym', 'fitness'])) {
      return (icon: Icons.favorite_rounded, color: palette.expense);
    }
    if (_matches(key, const ['bill', 'util', 'electric', 'water', 'internet', 'wifi', 'phone', 'telephone', 'roaming'])) {
      return (icon: Icons.receipt_rounded, color: palette.pending);
    }
    if (_matches(key, const ['cloth', 'apparel', 'shoe', 'fashion', 'beauty'])) {
      return (icon: Icons.checkroom_rounded, color: palette.accent);
    }
    if (_matches(key, const ['gift', 'allowance', 'mom', 'dad', 'family', 'donate', 'charity'])) {
      return (icon: Icons.card_giftcard_rounded, color: palette.income);
    }
    if (_matches(key, const ['sip', 'invest', 'ipo', 'stock', 'saving', 'fund', 'mutual'])) {
      return (icon: Icons.savings_rounded, color: palette.income);
    }
    if (_matches(key, const ['salary', 'payroll', 'income', 'bonus', 'freelance', 'sale', 'rental', 'refund', 'dividend'])) {
      return (icon: Icons.payments_rounded, color: palette.income);
    }
    if (_matches(key, const ['ecom', 'shop', 'online', 'amazon', 'electron', 'tech', 'gadget'])) {
      return (icon: Icons.shopping_bag_rounded, color: palette.transfer);
    }
    if (_matches(key, const ['entertain', 'movie', 'game', 'music', 'stream', 'netflix'])) {
      return (icon: Icons.movie_rounded, color: palette.accent);
    }
    if (_matches(key, const ['edu', 'book', 'course', 'school', 'tuition'])) {
      return (icon: Icons.school_rounded, color: palette.transfer);
    }
    if (_matches(key, const ['credit', 'card', 'bank', 'charge', 'fee', 'tax', 'insur'])) {
      return (icon: Icons.credit_card_rounded, color: palette.pending);
    }
    if (_matches(key, const ['loan', 'iou', 'receiv', 'debt', 'lend', 'borrow'])) {
      return (icon: Icons.people_alt_rounded, color: palette.transfer);
    }
    if (_matches(key, const ['baby', 'kid', 'child'])) {
      return (icon: Icons.child_care_rounded, color: palette.accent);
    }
    if (_matches(key, const ['adjust', 'reconcil'])) {
      return (icon: Icons.tune_rounded, color: palette.textSecondary);
    }

    const fallbackIcons = <IconData>[
      Icons.label_rounded,
      Icons.bookmark_rounded,
      Icons.category_rounded,
      Icons.inventory_2_rounded,
      Icons.star_rounded,
      Icons.push_pin_rounded,
    ];
    final colors = <Color>[
      palette.accent,
      palette.transfer,
      palette.income,
      palette.pending,
      palette.expense,
    ];
    final hash = key.codeUnits.fold<int>(0, (acc, c) => (acc * 31 + c) & 0x7fffffff);
    return (
      icon: fallbackIcons[hash % fallbackIcons.length],
      color: colors[hash % colors.length],
    );
  }

  static IconData accountIcon(String type) {
    return switch (type) {
      'cash' => Icons.payments_rounded,
      'liability' || 'liabilities' => Icons.credit_card_rounded,
      'expense' => Icons.storefront_rounded,
      'revenue' => Icons.south_west_rounded,
      _ => Icons.account_balance_rounded,
    };
  }

  static bool _matches(String key, List<String> tokens) {
    for (final t in tokens) {
      if (key.contains(t)) return true;
    }
    return false;
  }
}
