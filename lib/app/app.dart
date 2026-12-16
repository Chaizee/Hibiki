import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/di/injection.dart';
import '../core/l10n/app_locale.dart';
import '../core/l10n/locale_cubit.dart';
import '../core/theme/app_theme.dart';
import 'main_shell.dart';

class HibikiApp extends StatelessWidget {
  const HibikiApp({super.key, this.localeCubit});

  final LocaleCubit? localeCubit;

  @override
  Widget build(BuildContext context) {
    final cubit = localeCubit ?? getIt<LocaleCubit>();

    return BlocProvider<LocaleCubit>.value(
      value: cubit,
      child: BlocBuilder<LocaleCubit, AppLocale>(
        builder: (context, locale) {
          return MaterialApp(
            title: 'Hibiki',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            locale: locale.flutterLocale,
            supportedLocales: const [
              Locale('en'),
              Locale('ru'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const MainShell(),
          );
        },
      ),
    );
  }
}
