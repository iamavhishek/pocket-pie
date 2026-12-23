import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/skeleton.dart';

/// Shimmering placeholders for the summary and the first rows.
class ActivitySkeleton extends StatelessWidget {
  const ActivitySkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading transactions',
      child: const ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            AppCard(
              padding: EdgeInsets.all(AppSpace.s2),
              child: SkeletonBar(height: 40),
            ),
            SizedBox(height: AppSpace.s2),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpace.s1),
                child: SkeletonBar(height: 16, width: 96),
              ),
            ),
            SizedBox(height: AppSpace.s1),
            AppCard.flush(
              child: Column(
                children: <Widget>[SkeletonRow(), SkeletonRow(), SkeletonRow()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
