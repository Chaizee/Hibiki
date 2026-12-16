import 'package:drift/drift.dart';

/// Stores reflection journal entries created offline or synced from cloud.
class JournalEntries extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get body => text()();

  /// Daily pulse key (`steady` | `vibrant` | `foggy` | `gentle`).
  TextColumn get pulseKey => text().withDefault(const Constant('steady'))();

  /// Optional linked voice check-in ID.
  TextColumn get linkedCheckinId => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
