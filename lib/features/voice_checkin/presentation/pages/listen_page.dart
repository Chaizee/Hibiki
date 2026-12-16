import 'package:flutter/material.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class ListenPage extends StatelessWidget {
  const ListenPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.md),
            Text(l10n.listenHeadline, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.listenSubtitle, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.xl),
            Expanded(
              child: Center(
                child: Container(
                  width: 164,
                  height: 164,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.mint,
                  ),
                  child: const Icon(
                    Icons.mic_none_rounded,
                    size: 56,
                    color: AppColors.forest,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
