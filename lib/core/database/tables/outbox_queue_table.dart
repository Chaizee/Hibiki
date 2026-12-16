import 'package:drift/drift.dart';

/// Outbox queue for reliable offline-first cloud synchronization.
class OutboxSyncQueue extends Table {
  IntColumn get seq => integer().autoIncrement()();

  /// Domain aggregate type (`mood_checkin` | `journal_entry` | `profile`).
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();

  /// Mutation operation (`CREATE` | `UPDATE` | `DELETE`).
  TextColumn get operation => text()();

  /// Serialized JSON payload of the change.
  TextColumn get payloadJson => text()();

  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get nextRetryAt => dateTime().nullable()();
}
