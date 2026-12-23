import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nested/nested.dart';

import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo_impl.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo.dart';
import 'package:expense_manager_final/repositories/backup/backup_repo_impl.dart';
import 'package:expense_manager_final/repositories/export/export_repo.dart';
import 'package:expense_manager_final/repositories/export/export_repo_impl.dart';
import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/repositories/category/category_repo_impl.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo_impl.dart';
import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/repositories/source/source_repo_impl.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo_impl.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/files/file_service.dart';
import 'package:expense_manager_final/services/lock/biometric_auth.dart';
import 'package:expense_manager_final/services/lock/pin_store.dart';
import 'package:expense_manager_final/services/notifications/reminder_service.dart';
import 'package:expense_manager_final/services/instance/instance.dart';

/// Services and repositories for the whole app. Blocs read them with
/// `context.read<T>()` in `blocProvider()` or where a screen creates them.
///
/// Services from [instance] use `.value`: `makeInstance()` owns them and
/// they live as long as the app.
List<SingleChildWidget> repoProvider(Instance instance) {
  return <SingleChildWidget>[
    RepositoryProvider<AppDatabase>.value(value: instance.db),
    RepositoryProvider<PinStore>.value(value: instance.pinStore),
    RepositoryProvider<BiometricAuth>.value(value: instance.biometrics),
    RepositoryProvider<FileService>.value(value: instance.files),
    RepositoryProvider<ReminderService>.value(value: instance.reminders),
    RepositoryProvider<TransactionRepo>(
      create: (BuildContext context) =>
          TransactionRepoImpl(context.read<AppDatabase>()),
    ),
    RepositoryProvider<SourceRepo>(
      create: (BuildContext context) =>
          SourceRepoImpl(context.read<AppDatabase>()),
    ),
    RepositoryProvider<CategoryRepo>(
      create: (BuildContext context) =>
          CategoryRepoImpl(context.read<AppDatabase>()),
    ),
    RepositoryProvider<SettingsRepo>(
      create: (BuildContext context) => SettingsRepoImpl(
        context.read<AppDatabase>(),
        reminders: context.read<ReminderService>(),
        pinStore: context.read<PinStore>(),
      ),
    ),
    RepositoryProvider<BackupRepo>(
      create: (BuildContext context) => BackupRepoImpl(
        context.read<AppDatabase>(),
        files: context.read<FileService>(),
        pinStore: context.read<PinStore>(),
        reminders: context.read<ReminderService>(),
      ),
    ),
    RepositoryProvider<ExportRepo>(
      create: (BuildContext context) => ExportRepoImpl(
        transactions: context.read<TransactionRepo>(),
        files: context.read<FileService>(),
      ),
    ),
    RepositoryProvider<AppLockRepo>(
      create: (BuildContext context) => AppLockRepoImpl(
        context.read<AppDatabase>(),
        pinStore: context.read<PinStore>(),
        biometrics: context.read<BiometricAuth>(),
      ),
    ),
  ];
}
