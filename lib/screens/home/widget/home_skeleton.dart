import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/skeleton.dart';

/// Home while the first fetch runs: balance, two charts, recent rows.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading overview',
      child: const ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpace.s2,
          children: <Widget>[
            SkeletonBar(height: 224, radius: AppRadius.lg),
            AppCard(child: SkeletonBar(height: 152)),
            AppCard(child: SkeletonBar(height: 160)),
            AppCard.flush(
              child: Column(children: <Widget>[SkeletonRow(), SkeletonRow()]),
            ),
          ],
        ),
      ),
    );
  }
}
