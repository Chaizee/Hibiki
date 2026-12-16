import 'package:flutter/material.dart';

import '../core/l10n/app_strings.dart';
import '../core/theme/app_colors.dart';
import '../features/history/presentation/pages/history_page.dart';
import '../features/journal/presentation/pages/notes_page.dart';
import '../features/profile/presentation/pages/me_page.dart';
import '../features/voice_checkin/presentation/pages/listen_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const _pages = <Widget>[
    ListenPage(),
    HistoryPage(),
    NotesPage(),
    MePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.navHighlight,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.mic_none_rounded),
            label: l10n.navListen,
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            label: l10n.navHistory,
          ),
          NavigationDestination(
            icon: const Icon(Icons.description_outlined),
            label: l10n.navNotes,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            label: l10n.navMe,
          ),
        ],
      ),
    );
  }
}
