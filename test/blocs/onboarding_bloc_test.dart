import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';

import '../helpers/test_env.dart';

void main() {
  late TestEnv env;
  late OnboardingBloc bloc;

  setUp(() async {
    env = await TestEnv.create(seed: false);
    bloc = OnboardingBloc(
      settingsRepo: env.settings,
      categoryRepo: env.categories,
    );
  });
  tearDown(() async {
    await bloc.close();
    await env.close();
  });

  Future<OnboardingState> stepIs(OnboardingStep step) =>
      bloc.stream.firstWhere((OnboardingState s) => s.step == step);

  test('starts with 8 expense + 5 income categories selected', () {
    expect(bloc.state.step, OnboardingStep.welcome);
    expect(bloc.state.categories.length, 13);
  });

  test('empty source name blocks Next', () async {
    bloc.add(const OnboardingEvent.nextPressed());
    bloc.add(const OnboardingEvent.nextPressed());
    await stepIs(OnboardingStep.source);
    bloc.add(const OnboardingEvent.sourceChanged(name: '  '));
    bloc.add(const OnboardingEvent.nextPressed());
    final OnboardingState s = await bloc.stream.firstWhere(
      (OnboardingState s) => s.sourceNameMissing,
    );
    expect(s.step, OnboardingStep.source);
  });

  test('finish saves everything at once', () async {
    bloc.add(const OnboardingEvent.currencyPicked(code: 'EUR', symbol: '€'));
    bloc.add(
      const OnboardingEvent.sourceChanged(
        name: 'Bank account',
        type: SourceType.bank,
        openingBalance: 200000,
      ),
    );
    final StarterCategory pets = bloc.starters.firstWhere(
      (StarterCategory c) => c.name == 'Pets',
    );
    bloc.add(OnboardingEvent.categoryToggled(pets));
    bloc.add(const OnboardingEvent.reminderChanged(enabled: false));
    for (int i = 0; i < 4; i++) {
      bloc.add(const OnboardingEvent.nextPressed());
    }
    await stepIs(OnboardingStep.reminder);
    bloc.add(const OnboardingEvent.finished());
    await bloc.stream.firstWhere(
      (OnboardingState s) => s.status == OnboardingStatus.success,
    );

    final SettingsEntry settings = await env.settings.fetch();
    expect(settings.onboardingComplete, isTrue);
    expect(settings.currencySymbol, '€');
    expect(settings.reminderEnabled, isFalse);
    final List<SourceWithBalance> sources = await env.sources.fetchActive();
    expect(sources.single.source.name, 'Bank account');
    expect(sources.single.balance, 200000);
    final List<CategoryEntry> expense = await env.categories.fetchByKind(
      CategoryKind.expense,
    );
    expect(expense.length, 9);
    expect(expense.last.name, 'Pets');
  });

  test('failed finish saves nothing and returns to the source step', () async {
    bloc.add(
      const OnboardingEvent.sourceChanged(
        type: SourceType.cash,
        openingBalance: -5,
      ),
    );
    bloc.add(const OnboardingEvent.finished());
    final OnboardingState s = await bloc.stream.firstWhere(
      (OnboardingState s) => s.status == OnboardingStatus.failure,
    );
    expect(s.error, isA<InvalidAmountException>());
    expect(s.step, OnboardingStep.source);
    expect((await env.settings.fetch()).currencyCode, 'USD');
    expect((await env.settings.fetch()).onboardingComplete, isFalse);
  });
}
