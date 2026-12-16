import 'package:drift/drift.dart';

/// Local cache of built-in and CMS-delivered anti-stress practices.
class CachedPractices extends Table {
  TextColumn get id => text()();
  TextColumn get category => text()();
  TextColumn get titleEn => text()();
  TextColumn get titleRu => text()();
  TextColumn get subtitleEn => text().withDefault(const Constant(''))();
  TextColumn get subtitleRu => text().withDefault(const Constant(''))();
  IntColumn get durationSec => integer()();
  TextColumn get iconKey => text().withDefault(const Constant('spa'))();
  BoolColumn get isPremium => boolean().withDefault(const Constant(false))();
  TextColumn get localAudioPath => text().nullable()();
  TextColumn get remoteAudioUrl => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
