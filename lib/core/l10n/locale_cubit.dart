import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_locale.dart';

class LocaleCubit extends Cubit<AppLocale> {
  LocaleCubit({SharedPreferences? prefs})
      : _prefs = prefs,
        super(AppLocale.en);

  static const _prefKey = 'hibiki_locale_v2';

  SharedPreferences? _prefs;

  Future<void> load() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    emit(AppLocale.fromCode(prefs.getString(_prefKey)));
  }

  Future<void> setLocale(AppLocale locale) async {
    if (state == locale) return;
    emit(locale);
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, locale.code);
  }
}
