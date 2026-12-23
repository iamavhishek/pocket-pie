import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/repositories/app_lock/app_lock_models.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';
import 'package:expense_manager_final/repositories/backup/backup_models.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo.dart';
import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/screens/app_lock/app_lock_screen.dart';
import 'package:expense_manager_final/screens/backup/backup_screen.dart';
import 'package:expense_manager_final/screens/source_detail/source_detail_screen.dart';
import 'package:expense_manager_final/screens/transaction_detail/transaction_detail_screen.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/router/router.dart';
import 'package:expense_manager_final/widgets/skeleton.dart';

import 'helpers/app_harness.dart';

// Repos whose reads never finish.
class _SlowTransactions extends Fake implements TransactionRepo {
  @override
  Future<TransactionDetail?> fetchById(int id) =>
      Completer<TransactionDetail?>().future;

  @override
  Future<List<TransactionDetail>> fetchAll([TransactionFilter? filter]) =>
      Completer<List<TransactionDetail>>().future;
}

class _SlowSources extends Fake implements SourceRepo {
  @override
  Future<SourceWithBalance?> fetchById(int id) =>
      Completer<SourceWithBalance?>().future;
}

class _SlowAppLock extends Fake implements AppLockRepo {
  @override
  Future<AppLockConfig> fetchConfig() => Completer<AppLockConfig>().future;
}

class _SlowBackup extends Fake implements BackupRepo {
  @override
  Future<BackupInfo> fetchInfo() => Completer<BackupInfo>().future;
}

void main() {
  final Map<String, Widget> screens = <String, Widget>{
    'transaction': const TransactionDetailScreen(id: 1),
    'source': const SourceDetailScreen(id: 1),
    'app-lock': const AppLockScreen(),
    'backup': const BackupScreen(),
  };
  for (final MapEntry<String, Widget> e in screens.entries) {
    testWidgets('${e.key} shows a skeleton while it loads', (
      WidgetTester t,
    ) async {
      final TestApp app = await pumpApp(t, onboarded: true);
      await settle(t);
      unawaited(
        rootNavigatorKey.currentState!.push<void>(
          MaterialPageRoute<void>(
            builder: (BuildContext context) => MultiRepositoryProvider(
              providers: <RepositoryProvider<Object>>[
                RepositoryProvider<TransactionRepo>(
                  create: (_) => _SlowTransactions(),
                ),
                RepositoryProvider<SourceRepo>(create: (_) => _SlowSources()),
                RepositoryProvider<AppLockRepo>(create: (_) => _SlowAppLock()),
                RepositoryProvider<BackupRepo>(create: (_) => _SlowBackup()),
              ],
              child: e.value,
            ),
          ),
        ),
      );
      await settle(t);
      expect(find.byType(SkeletonBar), findsWidgets);
      expect(t.takeException(), isNull);
      await app.close(t);
    });
  }
}
