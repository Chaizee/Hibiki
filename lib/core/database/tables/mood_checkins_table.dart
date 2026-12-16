import 'package:drift/drift.dart';

/// Stores on-device voice mood check-ins (SSOT for History & Streak).
class MoodCheckins extends Table {
  TextColumn get id => text()();

  /// Local calendar day key in `YYYY-MM-DD` format.
  TextColumn get dateKey => text()();

  /// Predicted emotion class (`calm` | `joyful` | `tense` | `quiet`).
  TextColumn get emotion => text()();

  /// Stress estimate in range [0, 100].
  RealColumn get stressLevel => real()();

  /// Aggregate resonance score in range [0, 100].
  IntColumn get resonanceScore => integer()();

  /// Model version that produced this prediction (e.g. `1`, `2`).
  IntColumn get modelVersion => integer().withDefault(const Constant(1))();

  /// Optional JSON payload with signal/acoustic metadata (RMS, peak, probs).
  TextColumn get metadataJson => text().nullable()();

  DateTimeColumn get recordedAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
