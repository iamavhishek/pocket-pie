// Runs the real app on sample data (in memory, nothing is saved) and steps
// through the screens used in the store screenshots. Prints `SHOT <name>`
// when a screen is ready; `store_assets/source/capture.sh` takes the picture.
import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/helper/bloc_widget.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/main.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/categories_dao.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/instance/instances.dart';
import 'package:expense_manager_final/services/router/router.dart';
import 'package:expense_manager_final/services/router/router_path.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final AppDatabase db = await AppDatabase.makeInstance(
    NativeDatabase.memory(),
  );
  final int bank = await _seed(db);
  runApp(
    BlocInjector(
      instance: await makeInstance(db: db),
      child: const MyApp(),
    ),
  );
  await _wait(4);

  await _shot('home');
  _router.go(RoutePath.activity);
  await _shot('activity');
  _router.go(RoutePath.sources);
  await _shot('sources');
  unawaited(_router.push<void>(RoutePath.sourceFor(bank)));
  await _shot('source_detail');
  _router.pop();
  unawaited(_router.push<void>(RoutePath.addFor(type: 'expense')));
  await _wait(2);
  _focusedField()?.updateEditingValue(
    const TextEditingValue(
      text: '350',
      selection: TextSelection.collapsed(offset: 3),
    ),
  );
  // Tablets have room for the whole form: put the keyboard away.
  if (_isTablet) FocusManager.instance.primaryFocus?.unfocus();
  await _shot('add');
  _router.pop();
  unawaited(_router.push<void>(RoutePath.categories));
  await _shot('categories');
  _router.pop();
  unawaited(_router.push<void>(RoutePath.backup));
  await _shot('backup');
  _router.pop();
  unawaited(_router.push<void>(RoutePath.pinFor(verify: false)));
  await _shot('pin');
  _router.pop();
  await db.settingsDao.setTheme(ThemePreference.dark);
  _settings.add(const SettingsEvent.fetched());
  _router.go(RoutePath.home);
  await _shot('home_dark');
  debugPrint('SHOTS DONE');
}

BuildContext get _context => rootNavigatorKey.currentContext!;

bool get _isTablet => MediaQuery.sizeOf(_context).shortestSide > 600;

SettingsBloc get _settings => _context.read<SettingsBloc>();

GoRouter get _router => GoRouter.of(_context);

Future<void> _wait(int seconds) =>
    Future<void>.delayed(Duration(seconds: seconds));

/// Lets [name] settle, announces it, and holds it for the capture.
Future<void> _shot(String name) async {
  await _wait(3);
  debugPrint('SHOT $name');
  await _wait(6);
}

/// The text field being typed in, if any.
EditableTextState? _focusedField() {
  EditableTextState? found;
  void visit(Element e) {
    if (e is StatefulElement && e.state is EditableTextState) {
      final EditableTextState field = e.state as EditableTextState;
      if (field.widget.focusNode.hasFocus) found = field;
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(visit);
  return found;
}

/// Fills [db] with six months of sample data; returns the bank's id.
Future<int> _seed(AppDatabase db) async {
  await db.settingsDao.completeOnboarding();
  await db.settingsDao.setTheme(ThemePreference.light);
  await db.settingsDao.setCurrency(code: 'NPR', symbol: 'रू\u00A0');
  await db.settingsDao.setProfile(name: 'Asha', email: '');
  await db.categoriesDao.addStarters(
    CategoriesDao.starters.where((StarterCategory c) => c.selectedByDefault),
  );
  final Map<String, int> cat = <String, int>{
    for (final CategoryKind kind in CategoryKind.values)
      for (final CategoryEntry c in await db.categoriesDao.getByKind(kind))
        '${kind.name}:${c.name}': c.id,
  };
  final int bank = await db.sourcesDao.add(
    name: 'Bank account',
    type: SourceType.bank,
    openingBalance: 2850000,
  );
  final int cash = await db.sourcesDao.add(
    name: 'Cash',
    type: SourceType.cash,
    openingBalance: 350000,
  );
  final int wallet = await db.sourcesDao.add(
    name: 'Mobile wallet',
    type: SourceType.wallet,
    openingBalance: 1500000,
  );
  final int card = await db.sourcesDao.add(
    name: 'Credit card',
    type: SourceType.credit,
  );

  final DateTime now = DateTime.now();
  Future<void> add(
    DateTime at,
    TransactionType type,
    int amount,
    int source, {
    String? category,
    int? to,
    String? note,
  }) async {
    if (at.isAfter(now)) return;
    await db.transactionsDao.add(
      TransactionDraft(
        type: type,
        amount: amount,
        sourceId: source,
        toSourceId: to,
        categoryId: category == null ? null : cat['${type.name}:$category'],
        note: note,
        occurredAt: at,
      ),
    );
  }

  const TransactionType out = TransactionType.expense;
  for (int back = 5; back >= 0; back--) {
    DateTime on(int day, int hour, int minute) =>
        DateTime(now.year, now.month - back, day, hour, minute);
    // Small month-to-month differences.
    int vary(int amount) => amount + amount * (back * 7 % 11) ~/ 100;

    await add(
      on(1, 9, 0),
      TransactionType.income,
      5500000,
      bank,
      category: 'Salary',
      note: 'Monthly salary',
    );
    await add(
      on(2, 10, 0),
      TransactionType.transfer,
      800000,
      bank,
      to: cash,
      note: 'Cash for the month',
    );
    await add(
      on(3, 8, 30),
      out,
      1500000,
      bank,
      category: 'Bills',
      note: 'Room rent',
    );
    await add(
      on(4, 18, 10),
      out,
      vary(324000),
      card,
      category: 'Groceries',
      note: 'Weekly shop',
    );
    await add(
      on(6, 8, 5),
      out,
      120000,
      wallet,
      category: 'Transport',
      note: 'Bike fuel',
    );
    await add(
      on(8, 19, 40),
      out,
      vary(145000),
      card,
      category: 'Food',
      note: 'Dinner with friends',
    );
    await add(
      on(10, 12, 0),
      out,
      vary(168500),
      bank,
      category: 'Bills',
      note: 'Electricity',
    );
    await add(
      on(12, 17, 25),
      out,
      vary(420000),
      card,
      category: 'Shopping',
      note: 'Running shoes',
    );
    await add(
      on(14, 11, 0),
      TransactionType.income,
      1200000 + (back % 3) * 450000,
      bank,
      category: 'Freelance',
      note: 'Logo project',
    );
    await add(
      on(16, 9, 45),
      out,
      vary(86000),
      cash,
      category: 'Health',
      note: 'Pharmacy',
    );
    await add(
      on(18, 18, 30),
      out,
      vary(287500),
      card,
      category: 'Groceries',
      note: 'Weekly shop',
    );
    await add(
      on(20, 20, 15),
      out,
      90000,
      wallet,
      category: 'Leisure',
      note: 'Movie night',
    );
    await add(
      on(22, 15, 0),
      out,
      vary(200000),
      cash,
      category: 'Gifts',
      note: 'Birthday present',
    );
    await add(
      on(23, 10, 0),
      TransactionType.transfer,
      1100000,
      bank,
      to: card,
      note: 'Card payment',
    );
    await add(
      on(24, 13, 20),
      out,
      vary(118000),
      card,
      category: 'Food',
      note: 'Family lunch',
    );
  }

  // Always something recent, whatever day this runs on.
  DateTime ago(int days, int hour, int minute) =>
      DateTime(now.year, now.month, now.day - days, hour, minute);
  await add(ago(1, 18, 45), out, 164000, card, category: 'Groceries');
  await add(ago(1, 8, 20), out, 25000, wallet, category: 'Transport');
  await add(
    now.subtract(const Duration(hours: 5)),
    out,
    22000,
    cash,
    category: 'Food',
    note: 'Momo',
  );
  await add(
    now.subtract(const Duration(hours: 3)),
    out,
    4000,
    cash,
    category: 'Food',
    note: 'Milk tea',
  );
  return bank;
}
