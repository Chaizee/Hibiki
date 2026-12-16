import 'package:flutter/material.dart';

enum AppLocale {
  en('en'),
  ru('ru');

  const AppLocale(this.code);

  final String code;

  Locale get flutterLocale => Locale(code);

  static AppLocale fromCode(String? code) {
    if (code == 'ru') return AppLocale.ru;
    return AppLocale.en;
  }
}
