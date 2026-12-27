# AGENTS.md

Working guide for coding agents in this repo. Read this first.

## Repo at a glance

- **Root**: Pocket Pie, a Flutter app (Dart package `expense_manager_final`) — an offline-first personal
  expense manager. Drift/SQLite, `flutter_bloc` + `freezed`, repositories,
  GoRouter. `design/index.html` is the visual spec.
- There is no backend: the app is fully offline, with no accounts or cloud sync.

## Commands

Flutter (repo root):

```sh
flutter pub get
flutter analyze
flutter test
flutter test test/blocs/mutation_blocs_test.dart   # single file
dart run build_runner build --delete-conflicting-outputs   # after Drift/Freezed changes
```

## Flutter app rules (do not break)

- **Fully offline is non-negotiable.** Every feature works with no network and no
  account. Do not add network calls, accounts or cloud features unless asked.
- **Money & rules live in the DAOs.** Amounts are integer minor units; source
  balances are derived (`AppDatabase.balanceSql`), only `credit` sources may go
  below zero; transfers need two different sources and no category;
  expense/income need a category of matching kind; non-credit sources cannot be
  overdrawn; archive only zero-balance sources; keep at least one active
  source. Write operations run in transactions and throw `DbException` subtypes
  from `lib/services/db/db_exceptions.dart` (blocs map them to UI state). Do not
  duplicate or bypass these rules in UI/blocs.
- **Schema changes** require a Drift migration in `AppDatabase.migration`, a
  `schemaVersion` bump, updated backup/restore tests, and regenerated code.
  Never hand-edit `*.g.dart` / `*.freezed.dart`; run `build_runner`.
- **Backups** are whole SQLite snapshots (`backupTo` / `restoreFrom`):
  `user_version` 1..3 accepted, must contain the four app tables. The app-lock
  PIN lives in `PinStore` (platform keystore) and biometrics in `local_auth` —
  never put PINs/biometrics/secrets in SQLite, settings, backups, or uploads.
  After a restore, existing post-steps (PIN check, reminder re-sync, data
  refresh) must still run.
- **Architecture:** screens/widgets → blocs (`flutter_bloc` + `freezed`) →
  repository interface + `Impl` (`lib/repositories/<feature>/`) → services/DAOs.
  Register new repos in `lib/blocs/helper/repo_provider.dart` and app-wide blocs
  in `lib/blocs/helper/bloc_provider.dart`. Refetch after writes with
  `refreshAfterWrite`; after full data replacement use
  `refreshAfterDataReplaced` (`lib/blocs/helper/refresh.dart`).
- **Style/UI:** strict analyzer (`analysis_options.yaml` makes missing const,
  missing return types, implicit casts, raw types etc. errors). Use explicit
  types, package imports (`package:expense_manager_final/...`), existing theme
  tokens/widgets (`lib/themes/`, `lib/widgets/`) and the `design/index.html`
  spec. Match surrounding naming and file layout (`<feature>_screen.dart`,
  `widget/`, one BLoC per folder with event/state/freezed parts).
- **Tests:** tests live under `test/` mirroring `lib/`, using
  `test/helpers/test_env.dart`, `app_harness.dart`, `fakes.dart`. Add/extend
  tests for any behavior change; run `flutter analyze` and `flutter test`.

## Current status

- Flutter app is complete and functional locally; `pubspec.yaml` has no HTTP
  client.

## Definition of done

- Change matches `design/index.html` and existing patterns.
- `flutter analyze` clean, `flutter test` passes, offline behaviour intact.
