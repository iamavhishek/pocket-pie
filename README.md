# Pocket Pie

![Pocket Pie: know where your money goes](store_assets/google_play/feature-graphic-1024x500.png)

A simple expense tracker for iPhone, iPad and Android. It works fully offline:
no account, no server, and all data stays on the device.

## Features

- Expenses, income, and transfers between cash, bank, wallet and credit card
- Spending by category and cash flow by month
- Search and filters, custom categories, multiple currencies (including NPR)
- App lock with a PIN, fingerprint or face unlock
- Backup, restore and CSV export
- Daily reminder, light and dark mode

## Tech stack

| Area | What is used |
| --- | --- |
| App | [Flutter](https://flutter.dev) 3.50, Dart 3.14 |
| State management | BLoC with [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) |
| Immutable events, states and models | [`freezed`](https://pub.dev/packages/freezed) |
| Dependency injection | `RepositoryProvider` and `BlocProvider` from `flutter_bloc` (no service locator) |
| Database | SQLite through [`drift`](https://pub.dev/packages/drift), with DAOs and migrations |
| Navigation | [`go_router`](https://pub.dev/packages/go_router) |
| PIN storage | [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage) (Keychain / Keystore) |
| Fingerprint and face unlock | [`local_auth`](https://pub.dev/packages/local_auth) |
| Reminders | [`flutter_local_notifications`](https://pub.dev/packages/flutter_local_notifications), `timezone` |
| Backup and export files | `file_picker`, `share_plus`, `path_provider` |
| Icons and font | [`phosphoricons_flutter`](https://pub.dev/packages/phosphoricons_flutter), Poppins (bundled) |
| Code generation | `build_runner`, `drift_dev`, `freezed` |
| Tests | `flutter_test`, `integration_test` |

## Build and run

You need:

- Flutter 3.50.3 or newer on the stable channel (`flutter doctor` should be clean)
- For Android: Android Studio with SDK 37 and JDK 17. Runs on Android 7.0 (API 24) and up.
- For iOS: a Mac with Xcode. Runs on iOS 15 and up.

```sh
git clone git@github.com:iamavhishek/pocket-pie.git
cd pocket-pie
flutter pub get
flutter devices          # find a device ID
flutter run -d <id>
```

The generated files (`*.g.dart`, `*.freezed.dart`) are in the repo, so the app
runs right after `pub get`. Regenerate them after changing a Drift table, a DAO
or a Freezed class:

```sh
dart run build_runner build --delete-conflicting-outputs
```

### Release builds

```sh
flutter build apk --release         # Android, to install directly
flutter build appbundle --release   # Android, for Google Play
flutter build ipa --release         # iOS, for the App Store
```

Android release builds are still signed with the debug key, which Google Play
rejects. Before publishing, create an upload key and
[set up signing](https://docs.flutter.dev/deployment/android#sign-the-app) in
`android/app/build.gradle.kts`. Never commit the key or `key.properties`. For
iOS, choose your team under Signing & Capabilities in
`ios/Runner.xcworkspace`.

### Checks

```sh
flutter analyze
flutter test
flutter test integration_test/app_test.dart -d <id>
```

**The integration test erases the app's data on that device.** Use a simulator
or emulator, not your own phone.

## How it works

```
Screens and widgets   lib/screens, lib/widgets
        │  events ↓  states ↑
Blocs                 lib/blocs
        │
Repositories          lib/repositories   (interface + Impl)
        │
Services and DAOs     lib/services       (database, files, lock, notifications)
```

**Startup and dependency injection.** `main()` calls `makeInstance()`, which
opens the database and creates the device services once. `BlocInjector` then
provides them to the widget tree: services and repositories from
`lib/blocs/helper/repo_provider.dart`, app-wide blocs from
`lib/blocs/helper/bloc_provider.dart`. Each class gets what it needs through its
constructor, so tests can pass in fakes.

**State.** Each feature has a bloc with Freezed events and states. Data is
fetched with futures rather than streams, and blocs fetch again after a write.

**Database.** `AppDatabase` has four tables: sources, categories, transactions
and settings. Amounts are whole numbers in the smallest unit (paisa, cents), so
there are no rounding errors. Balances are never stored; they are worked out
from the transactions. Rules such as "only credit cards can go below zero" are
enforced in the DAOs, inside database transactions.

```
lib/
├── main.dart
├── blocs/          one folder per feature; helper/ has the providers
├── repositories/   one folder per feature
├── screens/        one folder per screen, with its own widget/ folder
├── services/       db/, files/, instance/, lock/, notifications/, router/
├── themes/         colors, text styles, spacing
├── utils/          money, dates, currencies, icons
└── widgets/        shared widgets
```

## More

- [`AGENTS.md`](AGENTS.md): project rules for contributors and coding agents
- [`store_assets/`](store_assets/README.md): logo, store images and listing text

The Dart package is still called `expense_manager_final`; only the app was
renamed. The app ID is `np.com.abhishekd.pocketpie`.
