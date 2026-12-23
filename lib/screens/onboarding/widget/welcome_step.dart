import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/hero_card.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/onboarding/onboarding_bloc.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';

/// Illustration, headline, Get started and Restore from a backup.
class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key});

  /// Opens Backup & restore. A restored backup already has its settings, so
  /// onboarding is over.
  Future<void> _restore(BuildContext context) async {
    await context.push<void>(RoutePath.backup);
    if (!context.mounted) return;
    if (context.read<SettingsBloc>().state.onboardingComplete) {
      context.go(RoutePath.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return CustomScrollView(
      slivers: <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.s2,
              AppSpace.s1,
              AppSpace.s2,
              AppSpace.s4,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _Illustration(),
                const SizedBox(height: AppSpace.s3),
                Text('Know where every dollar goes', style: context.text.h1),
                const SizedBox(height: AppSpace.s2),
                Text(
                  'Track spending, income and transfers across cash, cards '
                  'and accounts. Everything stays on this device.',
                  style: context.text.body.copyWith(color: c.textSecondary),
                ),
                const SizedBox(height: AppSpace.s3),
                const Spacer(),
                AppButton(
                  label: 'Get started',
                  onPressed: () => context.read<OnboardingBloc>().add(
                    const OnboardingEvent.nextPressed(),
                  ),
                ),
                const SizedBox(height: AppSpace.s1),
                AppButton(
                  label: 'Restore from a backup',
                  variant: AppButtonVariant.plain,
                  onPressed: () => _restore(context),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Tilted sample balance card with two floating amount chips.
class _Illustration extends StatelessWidget {
  const _Illustration();

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return ExcludeSemantics(
      child: SizedBox(
        height: 312,
        width: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: <Widget>[
            Transform.rotate(
              angle: -4 * math.pi / 180,
              child: const SizedBox(
                width: 280,
                child: HeroCard(
                  children: <Widget>[
                    HeroAmount(
                      label: 'Total balance',
                      amount: 1248050,
                      symbol: r'$',
                      gap: AppSpace.s2,
                    ),
                    HeroSplit(
                      left: (label: 'Income', value: r'+$4,200'),
                      right: (label: 'Expense', value: '$minusSign\$1,865'),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: AppSpace.s1,
              top: AppSpace.s2,
              child: _FloatChip(
                icon: AppGlyphs.briefcase,
                tone: c.category(3),
                label: r'+$4,200.00',
                color: c.success,
              ),
            ),
            Positioned(
              left: AppSpace.s1,
              bottom: AppSpace.s3,
              child: _FloatChip(
                icon: AppGlyphs.food,
                tone: c.category(0),
                label: '$minusSign\$12.40',
                color: c.danger,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatChip extends StatelessWidget {
  const _FloatChip({
    required this.icon,
    required this.tone,
    required this.label,
    required this.color,
  });

  final AppGlyph icon;
  final Tone tone;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.s1,
        AppSpace.s1,
        AppSpace.s2,
        AppSpace.s1,
      ),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.full),
        boxShadow: c.shadowMd,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconTile(icon: icon, tone: tone, size: 32, round: true),
          const SizedBox(width: AppSpace.s1),
          Text(label, style: context.text.labelStrong.copyWith(color: color)),
        ],
      ),
    );
  }
}
