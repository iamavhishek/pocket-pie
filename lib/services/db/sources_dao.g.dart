// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sources_dao.dart';

// ignore_for_file: type=lint
mixin _$SourcesDaoMixin on DatabaseAccessor<AppDatabase> {
  $SourcesTable get sources => attachedDatabase.sources;
  $CategoriesTable get categories => attachedDatabase.categories;
  $TransactionsTable get transactions => attachedDatabase.transactions;
  SourcesDaoManager get managers => SourcesDaoManager(this);
}

class SourcesDaoManager {
  final _$SourcesDaoMixin _db;
  SourcesDaoManager(this._db);
  $$SourcesTableTableManager get sources =>
      $$SourcesTableTableManager(_db.attachedDatabase, _db.sources);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db.attachedDatabase, _db.transactions);
}
