import 'package:flutter/widgets.dart' show IconData;
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// One Phosphor icon in the weights the app draws. `AppIcon` picks one.
class AppGlyph {
  const AppGlyph(this.regular, this.bold, this.fill);

  final IconData regular;

  /// For 16 px and smaller, where the regular lines get too thin.
  final IconData bold;

  /// Selected state (tab bar).
  final IconData fill;
}

/// The app's icon set, named by what each icon means here.
abstract final class AppGlyphs {
  static const AppGlyph home = AppGlyph(
    PhosphorIconsRegular.house,
    PhosphorIconsBold.house,
    PhosphorIconsFill.house,
  );
  static const AppGlyph plusCircle = AppGlyph(
    PhosphorIconsRegular.plusCircle,
    PhosphorIconsBold.plusCircle,
    PhosphorIconsFill.plusCircle,
  );

  /// Add button in the tab bar.
  static const AppGlyph addTile = AppGlyph(
    PhosphorIconsRegular.plusSquare,
    PhosphorIconsBold.plusSquare,
    PhosphorIconsFill.plusSquare,
  );
  static const AppGlyph wallet = AppGlyph(
    PhosphorIconsRegular.wallet,
    PhosphorIconsBold.wallet,
    PhosphorIconsFill.wallet,
  );
  static const AppGlyph gear = AppGlyph(
    PhosphorIconsRegular.gearSix,
    PhosphorIconsBold.gearSix,
    PhosphorIconsFill.gearSix,
  );
  static const AppGlyph down = AppGlyph(
    PhosphorIconsRegular.arrowDown,
    PhosphorIconsBold.arrowDown,
    PhosphorIconsFill.arrowDown,
  );
  static const AppGlyph up = AppGlyph(
    PhosphorIconsRegular.arrowUp,
    PhosphorIconsBold.arrowUp,
    PhosphorIconsFill.arrowUp,
  );
  static const AppGlyph cart = AppGlyph(
    PhosphorIconsRegular.shoppingCart,
    PhosphorIconsBold.shoppingCart,
    PhosphorIconsFill.shoppingCart,
  );
  static const AppGlyph food = AppGlyph(
    PhosphorIconsRegular.forkKnife,
    PhosphorIconsBold.forkKnife,
    PhosphorIconsFill.forkKnife,
  );
  static const AppGlyph car = AppGlyph(
    PhosphorIconsRegular.car,
    PhosphorIconsBold.car,
    PhosphorIconsFill.car,
  );
  static const AppGlyph bag = AppGlyph(
    PhosphorIconsRegular.handbag,
    PhosphorIconsBold.handbag,
    PhosphorIconsFill.handbag,
  );
  static const AppGlyph bolt = AppGlyph(
    PhosphorIconsRegular.lightning,
    PhosphorIconsBold.lightning,
    PhosphorIconsFill.lightning,
  );
  static const AppGlyph more = AppGlyph(
    PhosphorIconsRegular.dotsThree,
    PhosphorIconsBold.dotsThree,
    PhosphorIconsFill.dotsThree,
  );
  static const AppGlyph cash = AppGlyph(
    PhosphorIconsRegular.money,
    PhosphorIconsBold.money,
    PhosphorIconsFill.money,
  );
  static const AppGlyph bank = AppGlyph(
    PhosphorIconsRegular.bank,
    PhosphorIconsBold.bank,
    PhosphorIconsFill.bank,
  );
  static const AppGlyph card = AppGlyph(
    PhosphorIconsRegular.creditCard,
    PhosphorIconsBold.creditCard,
    PhosphorIconsFill.creditCard,
  );
  static const AppGlyph phone = AppGlyph(
    PhosphorIconsRegular.deviceMobile,
    PhosphorIconsBold.deviceMobile,
    PhosphorIconsFill.deviceMobile,
  );
  static const AppGlyph trash = AppGlyph(
    PhosphorIconsRegular.trash,
    PhosphorIconsBold.trash,
    PhosphorIconsFill.trash,
  );
  static const AppGlyph chevron = AppGlyph(
    PhosphorIconsRegular.caretRight,
    PhosphorIconsBold.caretRight,
    PhosphorIconsFill.caretRight,
  );
  static const AppGlyph chevronDown = AppGlyph(
    PhosphorIconsRegular.caretDown,
    PhosphorIconsBold.caretDown,
    PhosphorIconsFill.caretDown,
  );
  static const AppGlyph calendar = AppGlyph(
    PhosphorIconsRegular.calendarBlank,
    PhosphorIconsBold.calendarBlank,
    PhosphorIconsFill.calendarBlank,
  );
  static const AppGlyph note = AppGlyph(
    PhosphorIconsRegular.note,
    PhosphorIconsBold.note,
    PhosphorIconsFill.note,
  );
  static const AppGlyph bell = AppGlyph(
    PhosphorIconsRegular.bell,
    PhosphorIconsBold.bell,
    PhosphorIconsFill.bell,
  );
  static const AppGlyph moon = AppGlyph(
    PhosphorIconsRegular.moon,
    PhosphorIconsBold.moon,
    PhosphorIconsFill.moon,
  );
  static const AppGlyph coin = AppGlyph(
    PhosphorIconsRegular.currencyCircleDollar,
    PhosphorIconsBold.currencyCircleDollar,
    PhosphorIconsFill.currencyCircleDollar,
  );
  static const AppGlyph export = AppGlyph(
    PhosphorIconsRegular.uploadSimple,
    PhosphorIconsBold.uploadSimple,
    PhosphorIconsFill.uploadSimple,
  );
  static const AppGlyph cloud = AppGlyph(
    PhosphorIconsRegular.cloud,
    PhosphorIconsBold.cloud,
    PhosphorIconsFill.cloud,
  );
  static const AppGlyph lock = AppGlyph(
    PhosphorIconsRegular.lockSimple,
    PhosphorIconsBold.lockSimple,
    PhosphorIconsFill.lockSimple,
  );
  static const AppGlyph info = AppGlyph(
    PhosphorIconsRegular.info,
    PhosphorIconsBold.info,
    PhosphorIconsFill.info,
  );
  static const AppGlyph user = AppGlyph(
    PhosphorIconsRegular.user,
    PhosphorIconsBold.user,
    PhosphorIconsFill.user,
  );
  static const AppGlyph swap = AppGlyph(
    PhosphorIconsRegular.arrowsDownUp,
    PhosphorIconsBold.arrowsDownUp,
    PhosphorIconsFill.arrowsDownUp,
  );
  static const AppGlyph back = AppGlyph(
    PhosphorIconsRegular.caretLeft,
    PhosphorIconsBold.caretLeft,
    PhosphorIconsFill.caretLeft,
  );
  static const AppGlyph edit = AppGlyph(
    PhosphorIconsRegular.pencilSimple,
    PhosphorIconsBold.pencilSimple,
    PhosphorIconsFill.pencilSimple,
  );
  static const AppGlyph tag = AppGlyph(
    PhosphorIconsRegular.tag,
    PhosphorIconsBold.tag,
    PhosphorIconsFill.tag,
  );
  static const AppGlyph gift = AppGlyph(
    PhosphorIconsRegular.gift,
    PhosphorIconsBold.gift,
    PhosphorIconsFill.gift,
  );
  static const AppGlyph heart = AppGlyph(
    PhosphorIconsRegular.heart,
    PhosphorIconsBold.heart,
    PhosphorIconsFill.heart,
  );
  static const AppGlyph briefcase = AppGlyph(
    PhosphorIconsRegular.briefcase,
    PhosphorIconsBold.briefcase,
    PhosphorIconsFill.briefcase,
  );
  static const AppGlyph trend = AppGlyph(
    PhosphorIconsRegular.trendUp,
    PhosphorIconsBold.trendUp,
    PhosphorIconsFill.trendUp,
  );
  static const AppGlyph film = AppGlyph(
    PhosphorIconsRegular.filmStrip,
    PhosphorIconsBold.filmStrip,
    PhosphorIconsFill.filmStrip,
  );
  static const AppGlyph check = AppGlyph(
    PhosphorIconsRegular.check,
    PhosphorIconsBold.check,
    PhosphorIconsFill.check,
  );
  static const AppGlyph list = AppGlyph(
    PhosphorIconsRegular.listBullets,
    PhosphorIconsBold.listBullets,
    // The fill version is a solid box with the list cut out, which looks like
    // another icon. Bold keeps the shape.
    PhosphorIconsBold.listBullets,
  );
  static const AppGlyph close = AppGlyph(
    PhosphorIconsRegular.x,
    PhosphorIconsBold.x,
    PhosphorIconsFill.x,
  );
  static const AppGlyph search = AppGlyph(
    PhosphorIconsRegular.magnifyingGlass,
    PhosphorIconsBold.magnifyingGlass,
    PhosphorIconsFill.magnifyingGlass,
  );
  static const AppGlyph filter = AppGlyph(
    PhosphorIconsRegular.funnelSimple,
    PhosphorIconsBold.funnelSimple,
    PhosphorIconsFill.funnelSimple,
  );
  static const AppGlyph add = AppGlyph(
    PhosphorIconsRegular.plus,
    PhosphorIconsBold.plus,
    PhosphorIconsFill.plus,
  );
  static const AppGlyph alert = AppGlyph(
    PhosphorIconsRegular.warningCircle,
    PhosphorIconsBold.warningCircle,
    PhosphorIconsFill.warningCircle,
  );
  static const AppGlyph backspace = AppGlyph(
    PhosphorIconsRegular.backspace,
    PhosphorIconsBold.backspace,
    PhosphorIconsFill.backspace,
  );
  static const AppGlyph chart = AppGlyph(
    PhosphorIconsRegular.chartPieSlice,
    PhosphorIconsBold.chartPieSlice,
    PhosphorIconsFill.chartPieSlice,
  );
  static const AppGlyph clock = AppGlyph(
    PhosphorIconsRegular.clock,
    PhosphorIconsBold.clock,
    PhosphorIconsFill.clock,
  );
  static const AppGlyph key = AppGlyph(
    PhosphorIconsRegular.key,
    PhosphorIconsBold.key,
    PhosphorIconsFill.key,
  );
  static const AppGlyph file = AppGlyph(
    PhosphorIconsRegular.file,
    PhosphorIconsBold.file,
    PhosphorIconsFill.file,
  );
  static const AppGlyph copy = AppGlyph(
    PhosphorIconsRegular.copy,
    PhosphorIconsBold.copy,
    PhosphorIconsFill.copy,
  );
}
