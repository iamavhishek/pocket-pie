import 'dart:io';

import 'package:expense_manager_final/repositories/export/export_repo.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/files/file_service.dart';

/// [ExportRepo] writing to the temp folder and sharing with share_plus.
class ExportRepoImpl implements ExportRepo {
  ExportRepoImpl({
    required this._transactions,
    required this._files,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final TransactionRepo _transactions;
  final FileService _files;
  final DateTime Function() _now;

  @override
  Future<int> count(TransactionFilter filter) =>
      _transactions.countMatching(filter);

  static String _two(int n) => n.toString().padLeft(2, '0');

  @override
  Future<bool> exportAndShare(TransactionFilter filter) async {
    final String csv = await _transactions.exportCsv(filter);
    final DateTime t = _now();
    final Directory dir = await _files.tempDir();
    final File file = File(
      '${dir.path}/expenses-${t.year}-${_two(t.month)}-${_two(t.day)}.csv',
    );
    await file.writeAsString(csv);
    return _files.share(file.path, subject: 'Expense Manager export');
  }
}
