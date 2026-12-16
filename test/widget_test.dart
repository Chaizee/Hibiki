import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hibiki/app/app.dart';
import 'package:hibiki/core/l10n/locale_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('HibikiApp navigates tabs and toggles RU/EN locale', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final localeCubit = LocaleCubit();
    await localeCubit.load();
    addTearDown(localeCubit.close);

    await tester.pumpWidget(HibikiApp(localeCubit: localeCubit));
    await tester.pumpAndSettle();

    expect(find.text('Voice Check-In'), findsOneWidget);

    await tester.tap(find.text('Me'));
    await tester.pumpAndSettle();
    expect(find.text('Sanctuary Profile'), findsOneWidget);

    await tester.tap(find.text('Русский'));
    await tester.pumpAndSettle();
    expect(find.text('Профиль'), findsWidgets);
  });
}
