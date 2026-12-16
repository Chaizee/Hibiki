import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/cached_practices_table.dart';
import 'tables/journal_entries_table.dart';
import 'tables/mood_checkins_table.dart';
import 'tables/outbox_queue_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    MoodCheckins,
    JournalEntries,
    OutboxSyncQueue,
    CachedPractices,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'hibiki_sanctuary');
  }
}
