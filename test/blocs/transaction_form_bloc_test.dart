import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/blocs/transaction_form/transaction_form_bloc.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

import '../helpers/test_env.dart';

void main() {
  late TestEnv env;
  late TransactionFormBloc bloc;

  setUp(() async {
    env = await TestEnv.create();
    bloc = TransactionFormBloc(repo: env.transactions, now: () => TestEnv.day);
  });
  tearDown(() async {
    await bloc.close();
    await env.close();
  });

  Future<TransactionFormState> settle() => bloc.stream.firstWhere(
    (TransactionFormState s) =>
        s.status == TransactionFormStatus.success ||
        s.status == TransactionFormStatus.failure,
  );

  void typeAmount(String text) =>
      bloc.add(TransactionFormEvent.amountChanged(text));

  test('missing fields, then save a new expense', () async {
    bloc.add(TransactionFormEvent.started(sourceId: env.cash));
    bloc.add(const TransactionFormEvent.submitted());
    TransactionFormState s = await settle();
    expect(s.missing, <TransactionFormField>{
      TransactionFormField.amount,
      TransactionFormField.category,
    });

    typeAmount('12.4');
    bloc.add(TransactionFormEvent.categorySelected(env.food));
    bloc.add(const TransactionFormEvent.noteChanged('Lunch'));
    await bloc.stream.firstWhere((TransactionFormState s) => s.note == 'Lunch');
    expect(bloc.state.missing, isEmpty);
    expect(bloc.state.amount, 1240);

    bloc.add(const TransactionFormEvent.submitted());
    s = await settle();
    expect(s.status, TransactionFormStatus.success);
    final TransactionDetail? saved = await env.transactions.fetchById(
      s.savedId!,
    );
    expect(saved!.transaction.amount, 1240);
    expect(saved.transaction.occurredAt, TestEnv.day);
  });

  test('transfer over balance gives InsufficientBalanceException', () async {
    bloc.add(
      TransactionFormEvent.started(
        type: TransactionType.transfer,
        sourceId: env.credit,
      ),
    );
    bloc.add(TransactionFormEvent.toSourceSelected(env.cash));
    bloc.add(const TransactionFormEvent.sourcesSwapped());
    typeAmount('150');
    bloc.add(const TransactionFormEvent.submitted());
    TransactionFormState s = await settle();
    expect(s.sourceId, env.cash);
    expect(s.toSourceId, env.credit);
    expect(s.error, isA<InsufficientBalanceException>());

    typeAmount('15');
    s = await bloc.stream.firstWhere(
      (TransactionFormState s) => s.status == TransactionFormStatus.idle,
    );
    expect(s.error, isNull, reason: 'editing clears the error');
  });

  test('edit prefills and saves; type change resets category', () async {
    final int id = await env.transactions.add(env.expense(1240));
    bloc.add(TransactionFormEvent.started(editId: id));
    TransactionFormState s = await bloc.stream.firstWhere(
      (TransactionFormState s) =>
          s.loadStatus == TransactionFormLoadStatus.loaded,
    );
    expect(s.isEditing, isTrue);
    expect(s.amountText, '12.40');
    expect(s.categoryId, env.food);

    bloc.add(const TransactionFormEvent.typeChanged(TransactionType.income));
    s = await bloc.stream.firstWhere(
      (TransactionFormState s) => s.type == TransactionType.income,
    );
    expect(s.categoryId, isNull);
    bloc.add(TransactionFormEvent.categorySelected(env.salary));
    bloc.add(const TransactionFormEvent.submitted());
    s = await settle();
    expect(s.savedId, id);
    expect(await env.db.balanceOf(env.cash), 11240);
  });

  test('editing a missing transaction fails to load', () async {
    bloc.add(const TransactionFormEvent.started(editId: 999));
    final TransactionFormState s = await bloc.stream.firstWhere(
      (TransactionFormState s) =>
          s.loadStatus == TransactionFormLoadStatus.failure,
    );
    expect(s.loadError, isA<NotFoundException>());
  });

  test('duplicate prefills a new transaction dated now', () async {
    final int id = await env.transactions.add(
      env.expense(1240).copyWith(occurredAt: DateTime(2026, 11, 2, 8)),
    );
    bloc.add(TransactionFormEvent.started(copyOfId: id));
    TransactionFormState s = await bloc.stream.firstWhere(
      (TransactionFormState s) =>
          s.loadStatus == TransactionFormLoadStatus.loaded,
    );
    expect(s.isEditing, isFalse);
    expect(s.amountText, '12.40');
    expect(s.categoryId, env.food);
    expect(s.occurredAt, TestEnv.day);

    bloc.add(const TransactionFormEvent.submitted());
    s = await settle();
    expect(s.savedId, isNot(id));
    expect(await env.db.balanceOf(env.cash), 10000 - 2480);
  });
}
