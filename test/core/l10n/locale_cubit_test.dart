import 'package:flutter_test/flutter_test.dart';
import 'package:hibiki/core/l10n/app_locale.dart';
import 'package:hibiki/core/l10n/locale_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('LocaleCubit', () {
    test('defaults to English when no preference is stored', () async {
      SharedPreferences.setMockInitialValues({});
      final cubit = LocaleCubit();
      await cubit.load();

      expect(cubit.state, AppLocale.en);
      await cubit.close();
    });

    test('persists selected locale across instances', () async {
      SharedPreferences.setMockInitialValues({});
      final cubit = LocaleCubit();
      await cubit.load();
      await cubit.setLocale(AppLocale.ru);

      expect(cubit.state, AppLocale.ru);
      await cubit.close();

      final restored = LocaleCubit();
      await restored.load();
      expect(restored.state, AppLocale.ru);
      await restored.close();
    });
  });
}
