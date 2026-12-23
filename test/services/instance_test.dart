import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/instance/instance.dart';
import 'package:expense_manager_final/services/instance/instances.dart';

void main() {
  tearDown(disposeInstance);

  test('makeInstance returns one shared instance', () async {
    expect(() => instance, throwsStateError);
    final AppDatabase db = await AppDatabase.makeInstance(
      NativeDatabase.memory(),
    );
    final List<Instance> made = await Future.wait(<Future<Instance>>[
      makeInstance(db: db),
      makeInstance(),
    ]);
    expect(identical(made[0], made[1]), isTrue);
    expect(identical(instance, made[0]), isTrue);
    expect((await instance.db.settingsDao.get()).currencyCode, 'USD');
  });
}
