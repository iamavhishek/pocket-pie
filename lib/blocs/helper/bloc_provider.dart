import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nested/nested.dart';

import 'package:expense_manager_final/blocs/app_lock/app_lock_bloc.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/home/home_bloc.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_list/transaction_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_mutation/transaction_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';
import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';

/// App-wide blocs. Settings, sources and categories are fetched on start;
/// many screens and pickers read them. Home, the Activity list and
/// transaction deletes (with Undo) are app-wide too, so pushed screens can
/// refresh them after a write. Other blocs are created by their screen. Dependencies come from
/// `repoProvider()` above.
List<SingleChildWidget> blocProvider() {
  return <SingleChildWidget>[
    BlocProvider<AppLockBloc>(
      lazy: false,
      create: (BuildContext context) =>
          AppLockBloc(repo: context.read<AppLockRepo>())
            ..add(const AppLockEvent.started()),
    ),
    BlocProvider<SettingsBloc>(
      lazy: false,
      create: (BuildContext context) =>
          SettingsBloc(repo: context.read<SettingsRepo>())
            ..add(const SettingsEvent.fetched()),
    ),
    BlocProvider<SourceListBloc>(
      lazy: false,
      create: (BuildContext context) =>
          SourceListBloc(repo: context.read<SourceRepo>())
            ..add(const SourceListEvent.fetched()),
    ),
    BlocProvider<CategoryListBloc>(
      lazy: false,
      create: (BuildContext context) =>
          CategoryListBloc(repo: context.read<CategoryRepo>())
            ..add(const CategoryListEvent.fetched()),
    ),
    BlocProvider<HomeBloc>(
      create: (BuildContext context) => HomeBloc(
        transactionRepo: context.read<TransactionRepo>(),
        sourceRepo: context.read<SourceRepo>(),
      )..add(const HomeEvent.fetched()),
    ),
    BlocProvider<TransactionListBloc>(
      create: (BuildContext context) =>
          TransactionListBloc(repo: context.read<TransactionRepo>())
            ..add(const TransactionListEvent.fetched()),
    ),
    BlocProvider<TransactionMutationBloc>(
      create: (BuildContext context) =>
          TransactionMutationBloc(repo: context.read<TransactionRepo>()),
    ),
  ];
}
