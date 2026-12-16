import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/app_locale.dart';
import '../../../../core/l10n/app_strings.dart';
import '../../../../core/l10n/locale_cubit.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class MePage extends StatelessWidget {
  const MePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentLocale = context.watch<LocaleCubit>().state;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.md),
            Text(l10n.meHeadline, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.meSubtitle, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.xl),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.languageLabel, style: textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  SegmentedButton<AppLocale>(
                    segments: [
                      ButtonSegment(
                        value: AppLocale.en,
                        label: Text(l10n.languageEn),
                      ),
                      ButtonSegment(
                        value: AppLocale.ru,
                        label: Text(l10n.languageRu),
                      ),
                    ],
                    selected: {currentLocale},
                    onSelectionChanged: (selection) {
                      context.read<LocaleCubit>().setLocale(selection.first);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
