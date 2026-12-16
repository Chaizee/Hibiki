import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/app_database.dart';
import '../l10n/locale_cubit.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies({
  AppDatabase? database,
  SharedPreferences? sharedPreferences,
}) async {
  if (!getIt.isRegistered<SharedPreferences>()) {
    final prefs = sharedPreferences ?? await SharedPreferences.getInstance();
    getIt.registerSingleton<SharedPreferences>(prefs);
  }

  if (!getIt.isRegistered<FlutterSecureStorage>()) {
    getIt.registerLazySingleton<FlutterSecureStorage>(
      () => const FlutterSecureStorage(),
    );
  }

  if (!getIt.isRegistered<AppDatabase>()) {
    getIt.registerSingleton<AppDatabase>(database ?? AppDatabase());
  }

  if (!getIt.isRegistered<LocaleCubit>()) {
    final localeCubit = LocaleCubit(prefs: getIt<SharedPreferences>());
    await localeCubit.load();
    getIt.registerSingleton<LocaleCubit>(localeCubit);
  }
}
