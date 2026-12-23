import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/services/db/tables.dart';

/// Icon keys stored in the database (design sprite ids without `i-`)
/// mapped to app icons.
abstract final class AppIcons {
  /// Keys offered when creating a category, in picker order.
  static const List<String> categoryKeys = <String>[
    'food',
    'cart',
    'car',
    'bag',
    'heart',
    'gift',
    'bolt',
    'film',
    'home',
    'note',
    'brief',
    'trend',
    'coin',
    'edit',
    'phone',
    'tag',
  ];

  static AppGlyph of(String key) => switch (key) {
    'food' => AppGlyphs.food,
    'cart' => AppGlyphs.cart,
    'car' => AppGlyphs.car,
    'bag' => AppGlyphs.bag,
    'heart' => AppGlyphs.heart,
    'gift' => AppGlyphs.gift,
    'bolt' => AppGlyphs.bolt,
    'film' => AppGlyphs.film,
    'home' => AppGlyphs.home,
    'note' => AppGlyphs.note,
    'brief' => AppGlyphs.briefcase,
    'trend' => AppGlyphs.trend,
    'coin' => AppGlyphs.coin,
    'edit' => AppGlyphs.edit,
    'phone' => AppGlyphs.phone,
    'cash' => AppGlyphs.cash,
    'bank' => AppGlyphs.bank,
    'card' => AppGlyphs.card,
    'swap' => AppGlyphs.swap,
    _ => AppGlyphs.tag,
  };

  static AppGlyph source(SourceType type) => switch (type) {
    SourceType.cash => AppGlyphs.cash,
    SourceType.bank => AppGlyphs.bank,
    SourceType.wallet => AppGlyphs.phone,
    SourceType.credit => AppGlyphs.card,
  };

  static String sourceLabel(SourceType type) => switch (type) {
    SourceType.cash => 'Cash',
    SourceType.bank => 'Bank',
    SourceType.wallet => 'Wallet',
    SourceType.credit => 'Credit',
  };
}
