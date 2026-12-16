import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_locale.dart';
import 'locale_cubit.dart';

class AppStrings {
  const AppStrings(this.locale);

  final AppLocale locale;

  bool get isRu => locale == AppLocale.ru;

  String _t(String en, String ru) => isRu ? ru : en;

  String get appTitle => 'Hibiki';

  // Navigation
  String get navListen => _t('Listen', 'Слушать');
  String get navHistory => _t('History', 'История');
  String get navNotes => _t('Notes', 'Заметки');
  String get navMe => _t('Me', 'Профиль');

  // Shell / Stage 1 scaffolding labels
  String get listenHeadline => _t('Voice Check-In', 'Голосовой чек-ин');
  String get listenSubtitle => _t(
        'Offline-first on-device voice analysis (Stage 2: DSP & ML Parity).',
        'Оффлайн-анализ голоса на устройстве (Этап 2: DSP и ML Parity).',
      );

  String get historyHeadline => _t('Emotional History', 'Эмоциональная история');
  String get historySubtitle => _t(
        'Monthly calendar, resonance score, and daily streak powered by Drift.',
        'Календарь по месяцам, резонанс и стрик на базе локальной БД Drift.',
      );

  String get notesHeadline => _t('Reflection Journal', 'Дневник рефлексий');
  String get notesSubtitle => _t(
        'Instant local notes with daily pulse, search, and Outbox sync.',
        'Мгновенные локальные заметки с пульсом дня, поиском и Outbox-синхронизацией.',
      );

  String get meHeadline => _t('Sanctuary Profile', 'Профиль');
  String get meSubtitle => _t(
        'Streaks, milestones, language settings, and account sync.',
        'Серии дней, достижения, выбор языка и облачная синхронизация.',
      );

  String get languageLabel => _t('Language', 'Язык');
  String get languageEn => 'English';
  String get languageRu => 'Русский';
}

extension AppStringsContext on BuildContext {
  AppStrings get l10n => AppStrings(watch<LocaleCubit>().state);
  AppStrings get l10nRead => AppStrings(read<LocaleCubit>().state);
}
