/// Route paths. Tabs: home, activity, sources, settings. Everything else
/// is pushed over the tab bar.
abstract final class RoutePath {
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  static const String home = '/home';
  static const String activity = '/activity';
  static const String sources = '/sources';
  static const String settings = '/settings';

  /// New transaction. Query: `type` (expense|income|transfer), `source`,
  /// `copy` (transaction id to duplicate).
  static const String add = '/add';

  /// `/transactions/:id`
  static const String transaction = '/transactions/:id';

  /// `/transactions/:id/edit`
  static const String transactionEdit = '/transactions/:id/edit';

  /// `/sources/:id`
  static const String source = '/sources/:id';

  /// Activity filters; `extra` is the current `TransactionFilter`.
  static const String filters = '/filters';

  static const String categories = '/settings/categories';
  static const String currency = '/settings/currency';
  static const String appLock = '/settings/app-lock';
  static const String backup = '/settings/backup';

  /// PIN entry; query `mode` (create|verify), `title`. Pops with the PIN.
  static const String pin = '/pin';

  static String pinFor({required bool verify, String? title}) => Uri(
    path: pin,
    queryParameters: <String, String>{
      'mode': verify ? 'verify' : 'create',
      'title': ?title,
    },
  ).toString();

  static String addFor({String? type, int? sourceId, int? copyOf}) => Uri(
    path: add,
    queryParameters: <String, String>{
      'type': ?type,
      if (sourceId != null) 'source': '$sourceId',
      if (copyOf != null) 'copy': '$copyOf',
    },
  ).toString();

  static String transactionFor(int id) => '/transactions/$id';

  static String transactionEditFor(int id) => '/transactions/$id/edit';

  static String sourceFor(int id) => '/sources/$id';
}
