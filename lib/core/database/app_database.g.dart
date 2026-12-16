// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MoodCheckinsTable extends MoodCheckins
    with TableInfo<$MoodCheckinsTable, MoodCheckin> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoodCheckinsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emotionMeta = const VerificationMeta(
    'emotion',
  );
  @override
  late final GeneratedColumn<String> emotion = GeneratedColumn<String>(
    'emotion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stressLevelMeta = const VerificationMeta(
    'stressLevel',
  );
  @override
  late final GeneratedColumn<double> stressLevel = GeneratedColumn<double>(
    'stress_level',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resonanceScoreMeta = const VerificationMeta(
    'resonanceScore',
  );
  @override
  late final GeneratedColumn<int> resonanceScore = GeneratedColumn<int>(
    'resonance_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelVersionMeta = const VerificationMeta(
    'modelVersion',
  );
  @override
  late final GeneratedColumn<int> modelVersion = GeneratedColumn<int>(
    'model_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateKey,
    emotion,
    stressLevel,
    resonanceScore,
    modelVersion,
    metadataJson,
    recordedAt,
    updatedAt,
    isSynced,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mood_checkins';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoodCheckin> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('emotion')) {
      context.handle(
        _emotionMeta,
        emotion.isAcceptableOrUnknown(data['emotion']!, _emotionMeta),
      );
    } else if (isInserting) {
      context.missing(_emotionMeta);
    }
    if (data.containsKey('stress_level')) {
      context.handle(
        _stressLevelMeta,
        stressLevel.isAcceptableOrUnknown(
          data['stress_level']!,
          _stressLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stressLevelMeta);
    }
    if (data.containsKey('resonance_score')) {
      context.handle(
        _resonanceScoreMeta,
        resonanceScore.isAcceptableOrUnknown(
          data['resonance_score']!,
          _resonanceScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resonanceScoreMeta);
    }
    if (data.containsKey('model_version')) {
      context.handle(
        _modelVersionMeta,
        modelVersion.isAcceptableOrUnknown(
          data['model_version']!,
          _modelVersionMeta,
        ),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoodCheckin map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoodCheckin(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      emotion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emotion'],
      )!,
      stressLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stress_level'],
      )!,
      resonanceScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resonance_score'],
      )!,
      modelVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}model_version'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      ),
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $MoodCheckinsTable createAlias(String alias) {
    return $MoodCheckinsTable(attachedDatabase, alias);
  }
}

class MoodCheckin extends DataClass implements Insertable<MoodCheckin> {
  final String id;

  /// Local calendar day key in `YYYY-MM-DD` format.
  final String dateKey;

  /// Predicted emotion class (`calm` | `joyful` | `tense` | `quiet`).
  final String emotion;

  /// Stress estimate in range [0, 100].
  final double stressLevel;

  /// Aggregate resonance score in range [0, 100].
  final int resonanceScore;

  /// Model version that produced this prediction (e.g. `1`, `2`).
  final int modelVersion;

  /// Optional JSON payload with signal/acoustic metadata (RMS, peak, probs).
  final String? metadataJson;
  final DateTime recordedAt;
  final DateTime updatedAt;
  final bool isSynced;
  final bool isDeleted;
  const MoodCheckin({
    required this.id,
    required this.dateKey,
    required this.emotion,
    required this.stressLevel,
    required this.resonanceScore,
    required this.modelVersion,
    this.metadataJson,
    required this.recordedAt,
    required this.updatedAt,
    required this.isSynced,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['emotion'] = Variable<String>(emotion);
    map['stress_level'] = Variable<double>(stressLevel);
    map['resonance_score'] = Variable<int>(resonanceScore);
    map['model_version'] = Variable<int>(modelVersion);
    if (!nullToAbsent || metadataJson != null) {
      map['metadata_json'] = Variable<String>(metadataJson);
    }
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_synced'] = Variable<bool>(isSynced);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  MoodCheckinsCompanion toCompanion(bool nullToAbsent) {
    return MoodCheckinsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      emotion: Value(emotion),
      stressLevel: Value(stressLevel),
      resonanceScore: Value(resonanceScore),
      modelVersion: Value(modelVersion),
      metadataJson: metadataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(metadataJson),
      recordedAt: Value(recordedAt),
      updatedAt: Value(updatedAt),
      isSynced: Value(isSynced),
      isDeleted: Value(isDeleted),
    );
  }

  factory MoodCheckin.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoodCheckin(
      id: serializer.fromJson<String>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      emotion: serializer.fromJson<String>(json['emotion']),
      stressLevel: serializer.fromJson<double>(json['stressLevel']),
      resonanceScore: serializer.fromJson<int>(json['resonanceScore']),
      modelVersion: serializer.fromJson<int>(json['modelVersion']),
      metadataJson: serializer.fromJson<String?>(json['metadataJson']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'emotion': serializer.toJson<String>(emotion),
      'stressLevel': serializer.toJson<double>(stressLevel),
      'resonanceScore': serializer.toJson<int>(resonanceScore),
      'modelVersion': serializer.toJson<int>(modelVersion),
      'metadataJson': serializer.toJson<String?>(metadataJson),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isSynced': serializer.toJson<bool>(isSynced),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  MoodCheckin copyWith({
    String? id,
    String? dateKey,
    String? emotion,
    double? stressLevel,
    int? resonanceScore,
    int? modelVersion,
    Value<String?> metadataJson = const Value.absent(),
    DateTime? recordedAt,
    DateTime? updatedAt,
    bool? isSynced,
    bool? isDeleted,
  }) => MoodCheckin(
    id: id ?? this.id,
    dateKey: dateKey ?? this.dateKey,
    emotion: emotion ?? this.emotion,
    stressLevel: stressLevel ?? this.stressLevel,
    resonanceScore: resonanceScore ?? this.resonanceScore,
    modelVersion: modelVersion ?? this.modelVersion,
    metadataJson: metadataJson.present ? metadataJson.value : this.metadataJson,
    recordedAt: recordedAt ?? this.recordedAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isSynced: isSynced ?? this.isSynced,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  MoodCheckin copyWithCompanion(MoodCheckinsCompanion data) {
    return MoodCheckin(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      emotion: data.emotion.present ? data.emotion.value : this.emotion,
      stressLevel: data.stressLevel.present
          ? data.stressLevel.value
          : this.stressLevel,
      resonanceScore: data.resonanceScore.present
          ? data.resonanceScore.value
          : this.resonanceScore,
      modelVersion: data.modelVersion.present
          ? data.modelVersion.value
          : this.modelVersion,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoodCheckin(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('emotion: $emotion, ')
          ..write('stressLevel: $stressLevel, ')
          ..write('resonanceScore: $resonanceScore, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateKey,
    emotion,
    stressLevel,
    resonanceScore,
    modelVersion,
    metadataJson,
    recordedAt,
    updatedAt,
    isSynced,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoodCheckin &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.emotion == this.emotion &&
          other.stressLevel == this.stressLevel &&
          other.resonanceScore == this.resonanceScore &&
          other.modelVersion == this.modelVersion &&
          other.metadataJson == this.metadataJson &&
          other.recordedAt == this.recordedAt &&
          other.updatedAt == this.updatedAt &&
          other.isSynced == this.isSynced &&
          other.isDeleted == this.isDeleted);
}

class MoodCheckinsCompanion extends UpdateCompanion<MoodCheckin> {
  final Value<String> id;
  final Value<String> dateKey;
  final Value<String> emotion;
  final Value<double> stressLevel;
  final Value<int> resonanceScore;
  final Value<int> modelVersion;
  final Value<String?> metadataJson;
  final Value<DateTime> recordedAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isSynced;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const MoodCheckinsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.emotion = const Value.absent(),
    this.stressLevel = const Value.absent(),
    this.resonanceScore = const Value.absent(),
    this.modelVersion = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MoodCheckinsCompanion.insert({
    required String id,
    required String dateKey,
    required String emotion,
    required double stressLevel,
    required int resonanceScore,
    this.modelVersion = const Value.absent(),
    this.metadataJson = const Value.absent(),
    required DateTime recordedAt,
    required DateTime updatedAt,
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dateKey = Value(dateKey),
       emotion = Value(emotion),
       stressLevel = Value(stressLevel),
       resonanceScore = Value(resonanceScore),
       recordedAt = Value(recordedAt),
       updatedAt = Value(updatedAt);
  static Insertable<MoodCheckin> custom({
    Expression<String>? id,
    Expression<String>? dateKey,
    Expression<String>? emotion,
    Expression<double>? stressLevel,
    Expression<int>? resonanceScore,
    Expression<int>? modelVersion,
    Expression<String>? metadataJson,
    Expression<DateTime>? recordedAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isSynced,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (emotion != null) 'emotion': emotion,
      if (stressLevel != null) 'stress_level': stressLevel,
      if (resonanceScore != null) 'resonance_score': resonanceScore,
      if (modelVersion != null) 'model_version': modelVersion,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isSynced != null) 'is_synced': isSynced,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MoodCheckinsCompanion copyWith({
    Value<String>? id,
    Value<String>? dateKey,
    Value<String>? emotion,
    Value<double>? stressLevel,
    Value<int>? resonanceScore,
    Value<int>? modelVersion,
    Value<String?>? metadataJson,
    Value<DateTime>? recordedAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isSynced,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return MoodCheckinsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      emotion: emotion ?? this.emotion,
      stressLevel: stressLevel ?? this.stressLevel,
      resonanceScore: resonanceScore ?? this.resonanceScore,
      modelVersion: modelVersion ?? this.modelVersion,
      metadataJson: metadataJson ?? this.metadataJson,
      recordedAt: recordedAt ?? this.recordedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (emotion.present) {
      map['emotion'] = Variable<String>(emotion.value);
    }
    if (stressLevel.present) {
      map['stress_level'] = Variable<double>(stressLevel.value);
    }
    if (resonanceScore.present) {
      map['resonance_score'] = Variable<int>(resonanceScore.value);
    }
    if (modelVersion.present) {
      map['model_version'] = Variable<int>(modelVersion.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoodCheckinsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('emotion: $emotion, ')
          ..write('stressLevel: $stressLevel, ')
          ..write('resonanceScore: $resonanceScore, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pulseKeyMeta = const VerificationMeta(
    'pulseKey',
  );
  @override
  late final GeneratedColumn<String> pulseKey = GeneratedColumn<String>(
    'pulse_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('steady'),
  );
  static const VerificationMeta _linkedCheckinIdMeta = const VerificationMeta(
    'linkedCheckinId',
  );
  @override
  late final GeneratedColumn<String> linkedCheckinId = GeneratedColumn<String>(
    'linked_checkin_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    body,
    pulseKey,
    linkedCheckinId,
    createdAt,
    updatedAt,
    isSynced,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('pulse_key')) {
      context.handle(
        _pulseKeyMeta,
        pulseKey.isAcceptableOrUnknown(data['pulse_key']!, _pulseKeyMeta),
      );
    }
    if (data.containsKey('linked_checkin_id')) {
      context.handle(
        _linkedCheckinIdMeta,
        linkedCheckinId.isAcceptableOrUnknown(
          data['linked_checkin_id']!,
          _linkedCheckinIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      pulseKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pulse_key'],
      )!,
      linkedCheckinId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_checkin_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final String id;
  final String title;
  final String body;

  /// Daily pulse key (`steady` | `vibrant` | `foggy` | `gentle`).
  final String pulseKey;

  /// Optional linked voice check-in ID.
  final String? linkedCheckinId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isSynced;
  final bool isDeleted;
  const JournalEntry({
    required this.id,
    required this.title,
    required this.body,
    required this.pulseKey,
    this.linkedCheckinId,
    required this.createdAt,
    required this.updatedAt,
    required this.isSynced,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['pulse_key'] = Variable<String>(pulseKey);
    if (!nullToAbsent || linkedCheckinId != null) {
      map['linked_checkin_id'] = Variable<String>(linkedCheckinId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_synced'] = Variable<bool>(isSynced);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      title: Value(title),
      body: Value(body),
      pulseKey: Value(pulseKey),
      linkedCheckinId: linkedCheckinId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedCheckinId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isSynced: Value(isSynced),
      isDeleted: Value(isDeleted),
    );
  }

  factory JournalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      pulseKey: serializer.fromJson<String>(json['pulseKey']),
      linkedCheckinId: serializer.fromJson<String?>(json['linkedCheckinId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'pulseKey': serializer.toJson<String>(pulseKey),
      'linkedCheckinId': serializer.toJson<String?>(linkedCheckinId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isSynced': serializer.toJson<bool>(isSynced),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  JournalEntry copyWith({
    String? id,
    String? title,
    String? body,
    String? pulseKey,
    Value<String?> linkedCheckinId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isSynced,
    bool? isDeleted,
  }) => JournalEntry(
    id: id ?? this.id,
    title: title ?? this.title,
    body: body ?? this.body,
    pulseKey: pulseKey ?? this.pulseKey,
    linkedCheckinId: linkedCheckinId.present
        ? linkedCheckinId.value
        : this.linkedCheckinId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isSynced: isSynced ?? this.isSynced,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      pulseKey: data.pulseKey.present ? data.pulseKey.value : this.pulseKey,
      linkedCheckinId: data.linkedCheckinId.present
          ? data.linkedCheckinId.value
          : this.linkedCheckinId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('pulseKey: $pulseKey, ')
          ..write('linkedCheckinId: $linkedCheckinId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    body,
    pulseKey,
    linkedCheckinId,
    createdAt,
    updatedAt,
    isSynced,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.body == this.body &&
          other.pulseKey == this.pulseKey &&
          other.linkedCheckinId == this.linkedCheckinId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isSynced == this.isSynced &&
          other.isDeleted == this.isDeleted);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> body;
  final Value<String> pulseKey;
  final Value<String?> linkedCheckinId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isSynced;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.pulseKey = const Value.absent(),
    this.linkedCheckinId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    required String body,
    this.pulseKey = const Value.absent(),
    this.linkedCheckinId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       body = Value(body),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<JournalEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? pulseKey,
    Expression<String>? linkedCheckinId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isSynced,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (pulseKey != null) 'pulse_key': pulseKey,
      if (linkedCheckinId != null) 'linked_checkin_id': linkedCheckinId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isSynced != null) 'is_synced': isSynced,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? body,
    Value<String>? pulseKey,
    Value<String?>? linkedCheckinId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isSynced,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      pulseKey: pulseKey ?? this.pulseKey,
      linkedCheckinId: linkedCheckinId ?? this.linkedCheckinId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (pulseKey.present) {
      map['pulse_key'] = Variable<String>(pulseKey.value);
    }
    if (linkedCheckinId.present) {
      map['linked_checkin_id'] = Variable<String>(linkedCheckinId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('pulseKey: $pulseKey, ')
          ..write('linkedCheckinId: $linkedCheckinId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxSyncQueueTable extends OutboxSyncQueue
    with TableInfo<$OutboxSyncQueueTable, OutboxSyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxSyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextRetryAt = GeneratedColumn<DateTime>(
    'next_retry_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    entityType,
    entityId,
    operation,
    payloadJson,
    retryCount,
    lastError,
    createdAt,
    nextRetryAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxSyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  OutboxSyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxSyncQueueData(
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_retry_at'],
      ),
    );
  }

  @override
  $OutboxSyncQueueTable createAlias(String alias) {
    return $OutboxSyncQueueTable(attachedDatabase, alias);
  }
}

class OutboxSyncQueueData extends DataClass
    implements Insertable<OutboxSyncQueueData> {
  final int seq;

  /// Domain aggregate type (`mood_checkin` | `journal_entry` | `profile`).
  final String entityType;
  final String entityId;

  /// Mutation operation (`CREATE` | `UPDATE` | `DELETE`).
  final String operation;

  /// Serialized JSON payload of the change.
  final String payloadJson;
  final int retryCount;
  final String? lastError;
  final DateTime createdAt;
  final DateTime? nextRetryAt;
  const OutboxSyncQueueData({
    required this.seq,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.payloadJson,
    required this.retryCount,
    this.lastError,
    required this.createdAt,
    this.nextRetryAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt);
    }
    return map;
  }

  OutboxSyncQueueCompanion toCompanion(bool nullToAbsent) {
    return OutboxSyncQueueCompanion(
      seq: Value(seq),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
    );
  }

  factory OutboxSyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxSyncQueueData(
      seq: serializer.fromJson<int>(json['seq']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      nextRetryAt: serializer.fromJson<DateTime?>(json['nextRetryAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'nextRetryAt': serializer.toJson<DateTime?>(nextRetryAt),
    };
  }

  OutboxSyncQueueData copyWith({
    int? seq,
    String? entityType,
    String? entityId,
    String? operation,
    String? payloadJson,
    int? retryCount,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> nextRetryAt = const Value.absent(),
  }) => OutboxSyncQueueData(
    seq: seq ?? this.seq,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    retryCount: retryCount ?? this.retryCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
  );
  OutboxSyncQueueData copyWithCompanion(OutboxSyncQueueCompanion data) {
    return OutboxSyncQueueData(
      seq: data.seq.present ? data.seq.value : this.seq,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxSyncQueueData(')
          ..write('seq: $seq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextRetryAt: $nextRetryAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    seq,
    entityType,
    entityId,
    operation,
    payloadJson,
    retryCount,
    lastError,
    createdAt,
    nextRetryAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxSyncQueueData &&
          other.seq == this.seq &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.nextRetryAt == this.nextRetryAt);
}

class OutboxSyncQueueCompanion extends UpdateCompanion<OutboxSyncQueueData> {
  final Value<int> seq;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime?> nextRetryAt;
  const OutboxSyncQueueCompanion({
    this.seq = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
  });
  OutboxSyncQueueCompanion.insert({
    this.seq = const Value.absent(),
    required String entityType,
    required String entityId,
    required String operation,
    required String payloadJson,
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    this.nextRetryAt = const Value.absent(),
  }) : entityType = Value(entityType),
       entityId = Value(entityId),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<OutboxSyncQueueData> custom({
    Expression<int>? seq,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? nextRetryAt,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
    });
  }

  OutboxSyncQueueCompanion copyWith({
    Value<int>? seq,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<int>? retryCount,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
    Value<DateTime?>? nextRetryAt,
  }) {
    return OutboxSyncQueueCompanion(
      seq: seq ?? this.seq,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<DateTime>(nextRetryAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxSyncQueueCompanion(')
          ..write('seq: $seq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextRetryAt: $nextRetryAt')
          ..write(')'))
        .toString();
  }
}

class $CachedPracticesTable extends CachedPractices
    with TableInfo<$CachedPracticesTable, CachedPractice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPracticesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleEnMeta = const VerificationMeta(
    'titleEn',
  );
  @override
  late final GeneratedColumn<String> titleEn = GeneratedColumn<String>(
    'title_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleRuMeta = const VerificationMeta(
    'titleRu',
  );
  @override
  late final GeneratedColumn<String> titleRu = GeneratedColumn<String>(
    'title_ru',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtitleEnMeta = const VerificationMeta(
    'subtitleEn',
  );
  @override
  late final GeneratedColumn<String> subtitleEn = GeneratedColumn<String>(
    'subtitle_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _subtitleRuMeta = const VerificationMeta(
    'subtitleRu',
  );
  @override
  late final GeneratedColumn<String> subtitleRu = GeneratedColumn<String>(
    'subtitle_ru',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('spa'),
  );
  static const VerificationMeta _isPremiumMeta = const VerificationMeta(
    'isPremium',
  );
  @override
  late final GeneratedColumn<bool> isPremium = GeneratedColumn<bool>(
    'is_premium',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_premium" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _localAudioPathMeta = const VerificationMeta(
    'localAudioPath',
  );
  @override
  late final GeneratedColumn<String> localAudioPath = GeneratedColumn<String>(
    'local_audio_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteAudioUrlMeta = const VerificationMeta(
    'remoteAudioUrl',
  );
  @override
  late final GeneratedColumn<String> remoteAudioUrl = GeneratedColumn<String>(
    'remote_audio_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    category,
    titleEn,
    titleRu,
    subtitleEn,
    subtitleRu,
    durationSec,
    iconKey,
    isPremium,
    localAudioPath,
    remoteAudioUrl,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_practices';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedPractice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('title_en')) {
      context.handle(
        _titleEnMeta,
        titleEn.isAcceptableOrUnknown(data['title_en']!, _titleEnMeta),
      );
    } else if (isInserting) {
      context.missing(_titleEnMeta);
    }
    if (data.containsKey('title_ru')) {
      context.handle(
        _titleRuMeta,
        titleRu.isAcceptableOrUnknown(data['title_ru']!, _titleRuMeta),
      );
    } else if (isInserting) {
      context.missing(_titleRuMeta);
    }
    if (data.containsKey('subtitle_en')) {
      context.handle(
        _subtitleEnMeta,
        subtitleEn.isAcceptableOrUnknown(data['subtitle_en']!, _subtitleEnMeta),
      );
    }
    if (data.containsKey('subtitle_ru')) {
      context.handle(
        _subtitleRuMeta,
        subtitleRu.isAcceptableOrUnknown(data['subtitle_ru']!, _subtitleRuMeta),
      );
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
        _durationSecMeta,
        durationSec.isAcceptableOrUnknown(
          data['duration_sec']!,
          _durationSecMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    }
    if (data.containsKey('is_premium')) {
      context.handle(
        _isPremiumMeta,
        isPremium.isAcceptableOrUnknown(data['is_premium']!, _isPremiumMeta),
      );
    }
    if (data.containsKey('local_audio_path')) {
      context.handle(
        _localAudioPathMeta,
        localAudioPath.isAcceptableOrUnknown(
          data['local_audio_path']!,
          _localAudioPathMeta,
        ),
      );
    }
    if (data.containsKey('remote_audio_url')) {
      context.handle(
        _remoteAudioUrlMeta,
        remoteAudioUrl.isAcceptableOrUnknown(
          data['remote_audio_url']!,
          _remoteAudioUrlMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPractice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPractice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      titleEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_en'],
      )!,
      titleRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_ru'],
      )!,
      subtitleEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle_en'],
      )!,
      subtitleRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle_ru'],
      )!,
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      isPremium: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_premium'],
      )!,
      localAudioPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_audio_path'],
      ),
      remoteAudioUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_audio_url'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CachedPracticesTable createAlias(String alias) {
    return $CachedPracticesTable(attachedDatabase, alias);
  }
}

class CachedPractice extends DataClass implements Insertable<CachedPractice> {
  final String id;
  final String category;
  final String titleEn;
  final String titleRu;
  final String subtitleEn;
  final String subtitleRu;
  final int durationSec;
  final String iconKey;
  final bool isPremium;
  final String? localAudioPath;
  final String? remoteAudioUrl;
  final DateTime updatedAt;
  const CachedPractice({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleRu,
    required this.subtitleEn,
    required this.subtitleRu,
    required this.durationSec,
    required this.iconKey,
    required this.isPremium,
    this.localAudioPath,
    this.remoteAudioUrl,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category'] = Variable<String>(category);
    map['title_en'] = Variable<String>(titleEn);
    map['title_ru'] = Variable<String>(titleRu);
    map['subtitle_en'] = Variable<String>(subtitleEn);
    map['subtitle_ru'] = Variable<String>(subtitleRu);
    map['duration_sec'] = Variable<int>(durationSec);
    map['icon_key'] = Variable<String>(iconKey);
    map['is_premium'] = Variable<bool>(isPremium);
    if (!nullToAbsent || localAudioPath != null) {
      map['local_audio_path'] = Variable<String>(localAudioPath);
    }
    if (!nullToAbsent || remoteAudioUrl != null) {
      map['remote_audio_url'] = Variable<String>(remoteAudioUrl);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedPracticesCompanion toCompanion(bool nullToAbsent) {
    return CachedPracticesCompanion(
      id: Value(id),
      category: Value(category),
      titleEn: Value(titleEn),
      titleRu: Value(titleRu),
      subtitleEn: Value(subtitleEn),
      subtitleRu: Value(subtitleRu),
      durationSec: Value(durationSec),
      iconKey: Value(iconKey),
      isPremium: Value(isPremium),
      localAudioPath: localAudioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localAudioPath),
      remoteAudioUrl: remoteAudioUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteAudioUrl),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedPractice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPractice(
      id: serializer.fromJson<String>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      titleEn: serializer.fromJson<String>(json['titleEn']),
      titleRu: serializer.fromJson<String>(json['titleRu']),
      subtitleEn: serializer.fromJson<String>(json['subtitleEn']),
      subtitleRu: serializer.fromJson<String>(json['subtitleRu']),
      durationSec: serializer.fromJson<int>(json['durationSec']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      isPremium: serializer.fromJson<bool>(json['isPremium']),
      localAudioPath: serializer.fromJson<String?>(json['localAudioPath']),
      remoteAudioUrl: serializer.fromJson<String?>(json['remoteAudioUrl']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'category': serializer.toJson<String>(category),
      'titleEn': serializer.toJson<String>(titleEn),
      'titleRu': serializer.toJson<String>(titleRu),
      'subtitleEn': serializer.toJson<String>(subtitleEn),
      'subtitleRu': serializer.toJson<String>(subtitleRu),
      'durationSec': serializer.toJson<int>(durationSec),
      'iconKey': serializer.toJson<String>(iconKey),
      'isPremium': serializer.toJson<bool>(isPremium),
      'localAudioPath': serializer.toJson<String?>(localAudioPath),
      'remoteAudioUrl': serializer.toJson<String?>(remoteAudioUrl),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedPractice copyWith({
    String? id,
    String? category,
    String? titleEn,
    String? titleRu,
    String? subtitleEn,
    String? subtitleRu,
    int? durationSec,
    String? iconKey,
    bool? isPremium,
    Value<String?> localAudioPath = const Value.absent(),
    Value<String?> remoteAudioUrl = const Value.absent(),
    DateTime? updatedAt,
  }) => CachedPractice(
    id: id ?? this.id,
    category: category ?? this.category,
    titleEn: titleEn ?? this.titleEn,
    titleRu: titleRu ?? this.titleRu,
    subtitleEn: subtitleEn ?? this.subtitleEn,
    subtitleRu: subtitleRu ?? this.subtitleRu,
    durationSec: durationSec ?? this.durationSec,
    iconKey: iconKey ?? this.iconKey,
    isPremium: isPremium ?? this.isPremium,
    localAudioPath: localAudioPath.present
        ? localAudioPath.value
        : this.localAudioPath,
    remoteAudioUrl: remoteAudioUrl.present
        ? remoteAudioUrl.value
        : this.remoteAudioUrl,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CachedPractice copyWithCompanion(CachedPracticesCompanion data) {
    return CachedPractice(
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      titleEn: data.titleEn.present ? data.titleEn.value : this.titleEn,
      titleRu: data.titleRu.present ? data.titleRu.value : this.titleRu,
      subtitleEn: data.subtitleEn.present
          ? data.subtitleEn.value
          : this.subtitleEn,
      subtitleRu: data.subtitleRu.present
          ? data.subtitleRu.value
          : this.subtitleRu,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      isPremium: data.isPremium.present ? data.isPremium.value : this.isPremium,
      localAudioPath: data.localAudioPath.present
          ? data.localAudioPath.value
          : this.localAudioPath,
      remoteAudioUrl: data.remoteAudioUrl.present
          ? data.remoteAudioUrl.value
          : this.remoteAudioUrl,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPractice(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('titleEn: $titleEn, ')
          ..write('titleRu: $titleRu, ')
          ..write('subtitleEn: $subtitleEn, ')
          ..write('subtitleRu: $subtitleRu, ')
          ..write('durationSec: $durationSec, ')
          ..write('iconKey: $iconKey, ')
          ..write('isPremium: $isPremium, ')
          ..write('localAudioPath: $localAudioPath, ')
          ..write('remoteAudioUrl: $remoteAudioUrl, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    category,
    titleEn,
    titleRu,
    subtitleEn,
    subtitleRu,
    durationSec,
    iconKey,
    isPremium,
    localAudioPath,
    remoteAudioUrl,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPractice &&
          other.id == this.id &&
          other.category == this.category &&
          other.titleEn == this.titleEn &&
          other.titleRu == this.titleRu &&
          other.subtitleEn == this.subtitleEn &&
          other.subtitleRu == this.subtitleRu &&
          other.durationSec == this.durationSec &&
          other.iconKey == this.iconKey &&
          other.isPremium == this.isPremium &&
          other.localAudioPath == this.localAudioPath &&
          other.remoteAudioUrl == this.remoteAudioUrl &&
          other.updatedAt == this.updatedAt);
}

class CachedPracticesCompanion extends UpdateCompanion<CachedPractice> {
  final Value<String> id;
  final Value<String> category;
  final Value<String> titleEn;
  final Value<String> titleRu;
  final Value<String> subtitleEn;
  final Value<String> subtitleRu;
  final Value<int> durationSec;
  final Value<String> iconKey;
  final Value<bool> isPremium;
  final Value<String?> localAudioPath;
  final Value<String?> remoteAudioUrl;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedPracticesCompanion({
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.titleEn = const Value.absent(),
    this.titleRu = const Value.absent(),
    this.subtitleEn = const Value.absent(),
    this.subtitleRu = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.isPremium = const Value.absent(),
    this.localAudioPath = const Value.absent(),
    this.remoteAudioUrl = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedPracticesCompanion.insert({
    required String id,
    required String category,
    required String titleEn,
    required String titleRu,
    this.subtitleEn = const Value.absent(),
    this.subtitleRu = const Value.absent(),
    required int durationSec,
    this.iconKey = const Value.absent(),
    this.isPremium = const Value.absent(),
    this.localAudioPath = const Value.absent(),
    this.remoteAudioUrl = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       category = Value(category),
       titleEn = Value(titleEn),
       titleRu = Value(titleRu),
       durationSec = Value(durationSec),
       updatedAt = Value(updatedAt);
  static Insertable<CachedPractice> custom({
    Expression<String>? id,
    Expression<String>? category,
    Expression<String>? titleEn,
    Expression<String>? titleRu,
    Expression<String>? subtitleEn,
    Expression<String>? subtitleRu,
    Expression<int>? durationSec,
    Expression<String>? iconKey,
    Expression<bool>? isPremium,
    Expression<String>? localAudioPath,
    Expression<String>? remoteAudioUrl,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (titleEn != null) 'title_en': titleEn,
      if (titleRu != null) 'title_ru': titleRu,
      if (subtitleEn != null) 'subtitle_en': subtitleEn,
      if (subtitleRu != null) 'subtitle_ru': subtitleRu,
      if (durationSec != null) 'duration_sec': durationSec,
      if (iconKey != null) 'icon_key': iconKey,
      if (isPremium != null) 'is_premium': isPremium,
      if (localAudioPath != null) 'local_audio_path': localAudioPath,
      if (remoteAudioUrl != null) 'remote_audio_url': remoteAudioUrl,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedPracticesCompanion copyWith({
    Value<String>? id,
    Value<String>? category,
    Value<String>? titleEn,
    Value<String>? titleRu,
    Value<String>? subtitleEn,
    Value<String>? subtitleRu,
    Value<int>? durationSec,
    Value<String>? iconKey,
    Value<bool>? isPremium,
    Value<String?>? localAudioPath,
    Value<String?>? remoteAudioUrl,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CachedPracticesCompanion(
      id: id ?? this.id,
      category: category ?? this.category,
      titleEn: titleEn ?? this.titleEn,
      titleRu: titleRu ?? this.titleRu,
      subtitleEn: subtitleEn ?? this.subtitleEn,
      subtitleRu: subtitleRu ?? this.subtitleRu,
      durationSec: durationSec ?? this.durationSec,
      iconKey: iconKey ?? this.iconKey,
      isPremium: isPremium ?? this.isPremium,
      localAudioPath: localAudioPath ?? this.localAudioPath,
      remoteAudioUrl: remoteAudioUrl ?? this.remoteAudioUrl,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (titleEn.present) {
      map['title_en'] = Variable<String>(titleEn.value);
    }
    if (titleRu.present) {
      map['title_ru'] = Variable<String>(titleRu.value);
    }
    if (subtitleEn.present) {
      map['subtitle_en'] = Variable<String>(subtitleEn.value);
    }
    if (subtitleRu.present) {
      map['subtitle_ru'] = Variable<String>(subtitleRu.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (isPremium.present) {
      map['is_premium'] = Variable<bool>(isPremium.value);
    }
    if (localAudioPath.present) {
      map['local_audio_path'] = Variable<String>(localAudioPath.value);
    }
    if (remoteAudioUrl.present) {
      map['remote_audio_url'] = Variable<String>(remoteAudioUrl.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPracticesCompanion(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('titleEn: $titleEn, ')
          ..write('titleRu: $titleRu, ')
          ..write('subtitleEn: $subtitleEn, ')
          ..write('subtitleRu: $subtitleRu, ')
          ..write('durationSec: $durationSec, ')
          ..write('iconKey: $iconKey, ')
          ..write('isPremium: $isPremium, ')
          ..write('localAudioPath: $localAudioPath, ')
          ..write('remoteAudioUrl: $remoteAudioUrl, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MoodCheckinsTable moodCheckins = $MoodCheckinsTable(this);
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  late final $OutboxSyncQueueTable outboxSyncQueue = $OutboxSyncQueueTable(
    this,
  );
  late final $CachedPracticesTable cachedPractices = $CachedPracticesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    moodCheckins,
    journalEntries,
    outboxSyncQueue,
    cachedPractices,
  ];
}

typedef $$MoodCheckinsTableCreateCompanionBuilder =
    MoodCheckinsCompanion Function({
      required String id,
      required String dateKey,
      required String emotion,
      required double stressLevel,
      required int resonanceScore,
      Value<int> modelVersion,
      Value<String?> metadataJson,
      required DateTime recordedAt,
      required DateTime updatedAt,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$MoodCheckinsTableUpdateCompanionBuilder =
    MoodCheckinsCompanion Function({
      Value<String> id,
      Value<String> dateKey,
      Value<String> emotion,
      Value<double> stressLevel,
      Value<int> resonanceScore,
      Value<int> modelVersion,
      Value<String?> metadataJson,
      Value<DateTime> recordedAt,
      Value<DateTime> updatedAt,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$MoodCheckinsTableFilterComposer
    extends Composer<_$AppDatabase, $MoodCheckinsTable> {
  $$MoodCheckinsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emotion => $composableBuilder(
    column: $table.emotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get resonanceScore => $composableBuilder(
    column: $table.resonanceScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MoodCheckinsTableOrderingComposer
    extends Composer<_$AppDatabase, $MoodCheckinsTable> {
  $$MoodCheckinsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emotion => $composableBuilder(
    column: $table.emotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get resonanceScore => $composableBuilder(
    column: $table.resonanceScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoodCheckinsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoodCheckinsTable> {
  $$MoodCheckinsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get emotion =>
      $composableBuilder(column: $table.emotion, builder: (column) => column);

  GeneratedColumn<double> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get resonanceScore => $composableBuilder(
    column: $table.resonanceScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$MoodCheckinsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoodCheckinsTable,
          MoodCheckin,
          $$MoodCheckinsTableFilterComposer,
          $$MoodCheckinsTableOrderingComposer,
          $$MoodCheckinsTableAnnotationComposer,
          $$MoodCheckinsTableCreateCompanionBuilder,
          $$MoodCheckinsTableUpdateCompanionBuilder,
          (
            MoodCheckin,
            BaseReferences<_$AppDatabase, $MoodCheckinsTable, MoodCheckin>,
          ),
          MoodCheckin,
          PrefetchHooks Function()
        > {
  $$MoodCheckinsTableTableManager(_$AppDatabase db, $MoodCheckinsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoodCheckinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoodCheckinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoodCheckinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<String> emotion = const Value.absent(),
                Value<double> stressLevel = const Value.absent(),
                Value<int> resonanceScore = const Value.absent(),
                Value<int> modelVersion = const Value.absent(),
                Value<String?> metadataJson = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoodCheckinsCompanion(
                id: id,
                dateKey: dateKey,
                emotion: emotion,
                stressLevel: stressLevel,
                resonanceScore: resonanceScore,
                modelVersion: modelVersion,
                metadataJson: metadataJson,
                recordedAt: recordedAt,
                updatedAt: updatedAt,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dateKey,
                required String emotion,
                required double stressLevel,
                required int resonanceScore,
                Value<int> modelVersion = const Value.absent(),
                Value<String?> metadataJson = const Value.absent(),
                required DateTime recordedAt,
                required DateTime updatedAt,
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoodCheckinsCompanion.insert(
                id: id,
                dateKey: dateKey,
                emotion: emotion,
                stressLevel: stressLevel,
                resonanceScore: resonanceScore,
                modelVersion: modelVersion,
                metadataJson: metadataJson,
                recordedAt: recordedAt,
                updatedAt: updatedAt,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MoodCheckinsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoodCheckinsTable,
      MoodCheckin,
      $$MoodCheckinsTableFilterComposer,
      $$MoodCheckinsTableOrderingComposer,
      $$MoodCheckinsTableAnnotationComposer,
      $$MoodCheckinsTableCreateCompanionBuilder,
      $$MoodCheckinsTableUpdateCompanionBuilder,
      (
        MoodCheckin,
        BaseReferences<_$AppDatabase, $MoodCheckinsTable, MoodCheckin>,
      ),
      MoodCheckin,
      PrefetchHooks Function()
    >;
typedef $$JournalEntriesTableCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      required String id,
      Value<String> title,
      required String body,
      Value<String> pulseKey,
      Value<String?> linkedCheckinId,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$JournalEntriesTableUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> body,
      Value<String> pulseKey,
      Value<String?> linkedCheckinId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$JournalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pulseKey => $composableBuilder(
    column: $table.pulseKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedCheckinId => $composableBuilder(
    column: $table.linkedCheckinId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pulseKey => $composableBuilder(
    column: $table.pulseKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedCheckinId => $composableBuilder(
    column: $table.linkedCheckinId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get pulseKey =>
      $composableBuilder(column: $table.pulseKey, builder: (column) => column);

  GeneratedColumn<String> get linkedCheckinId => $composableBuilder(
    column: $table.linkedCheckinId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$JournalEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTable,
          JournalEntry,
          $$JournalEntriesTableFilterComposer,
          $$JournalEntriesTableOrderingComposer,
          $$JournalEntriesTableAnnotationComposer,
          $$JournalEntriesTableCreateCompanionBuilder,
          $$JournalEntriesTableUpdateCompanionBuilder,
          (
            JournalEntry,
            BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry>,
          ),
          JournalEntry,
          PrefetchHooks Function()
        > {
  $$JournalEntriesTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> pulseKey = const Value.absent(),
                Value<String?> linkedCheckinId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                title: title,
                body: body,
                pulseKey: pulseKey,
                linkedCheckinId: linkedCheckinId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> title = const Value.absent(),
                required String body,
                Value<String> pulseKey = const Value.absent(),
                Value<String?> linkedCheckinId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion.insert(
                id: id,
                title: title,
                body: body,
                pulseKey: pulseKey,
                linkedCheckinId: linkedCheckinId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTable,
      JournalEntry,
      $$JournalEntriesTableFilterComposer,
      $$JournalEntriesTableOrderingComposer,
      $$JournalEntriesTableAnnotationComposer,
      $$JournalEntriesTableCreateCompanionBuilder,
      $$JournalEntriesTableUpdateCompanionBuilder,
      (
        JournalEntry,
        BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry>,
      ),
      JournalEntry,
      PrefetchHooks Function()
    >;
typedef $$OutboxSyncQueueTableCreateCompanionBuilder =
    OutboxSyncQueueCompanion Function({
      Value<int> seq,
      required String entityType,
      required String entityId,
      required String operation,
      required String payloadJson,
      Value<int> retryCount,
      Value<String?> lastError,
      required DateTime createdAt,
      Value<DateTime?> nextRetryAt,
    });
typedef $$OutboxSyncQueueTableUpdateCompanionBuilder =
    OutboxSyncQueueCompanion Function({
      Value<int> seq,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> operation,
      Value<String> payloadJson,
      Value<int> retryCount,
      Value<String?> lastError,
      Value<DateTime> createdAt,
      Value<DateTime?> nextRetryAt,
    });

class $$OutboxSyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxSyncQueueTable> {
  $$OutboxSyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxSyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxSyncQueueTable> {
  $$OutboxSyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxSyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxSyncQueueTable> {
  $$OutboxSyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );
}

class $$OutboxSyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxSyncQueueTable,
          OutboxSyncQueueData,
          $$OutboxSyncQueueTableFilterComposer,
          $$OutboxSyncQueueTableOrderingComposer,
          $$OutboxSyncQueueTableAnnotationComposer,
          $$OutboxSyncQueueTableCreateCompanionBuilder,
          $$OutboxSyncQueueTableUpdateCompanionBuilder,
          (
            OutboxSyncQueueData,
            BaseReferences<
              _$AppDatabase,
              $OutboxSyncQueueTable,
              OutboxSyncQueueData
            >,
          ),
          OutboxSyncQueueData,
          PrefetchHooks Function()
        > {
  $$OutboxSyncQueueTableTableManager(
    _$AppDatabase db,
    $OutboxSyncQueueTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxSyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxSyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxSyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> nextRetryAt = const Value.absent(),
              }) => OutboxSyncQueueCompanion(
                seq: seq,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                retryCount: retryCount,
                lastError: lastError,
                createdAt: createdAt,
                nextRetryAt: nextRetryAt,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String entityType,
                required String entityId,
                required String operation,
                required String payloadJson,
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> nextRetryAt = const Value.absent(),
              }) => OutboxSyncQueueCompanion.insert(
                seq: seq,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                retryCount: retryCount,
                lastError: lastError,
                createdAt: createdAt,
                nextRetryAt: nextRetryAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxSyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxSyncQueueTable,
      OutboxSyncQueueData,
      $$OutboxSyncQueueTableFilterComposer,
      $$OutboxSyncQueueTableOrderingComposer,
      $$OutboxSyncQueueTableAnnotationComposer,
      $$OutboxSyncQueueTableCreateCompanionBuilder,
      $$OutboxSyncQueueTableUpdateCompanionBuilder,
      (
        OutboxSyncQueueData,
        BaseReferences<
          _$AppDatabase,
          $OutboxSyncQueueTable,
          OutboxSyncQueueData
        >,
      ),
      OutboxSyncQueueData,
      PrefetchHooks Function()
    >;
typedef $$CachedPracticesTableCreateCompanionBuilder =
    CachedPracticesCompanion Function({
      required String id,
      required String category,
      required String titleEn,
      required String titleRu,
      Value<String> subtitleEn,
      Value<String> subtitleRu,
      required int durationSec,
      Value<String> iconKey,
      Value<bool> isPremium,
      Value<String?> localAudioPath,
      Value<String?> remoteAudioUrl,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CachedPracticesTableUpdateCompanionBuilder =
    CachedPracticesCompanion Function({
      Value<String> id,
      Value<String> category,
      Value<String> titleEn,
      Value<String> titleRu,
      Value<String> subtitleEn,
      Value<String> subtitleRu,
      Value<int> durationSec,
      Value<String> iconKey,
      Value<bool> isPremium,
      Value<String?> localAudioPath,
      Value<String?> remoteAudioUrl,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CachedPracticesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPracticesTable> {
  $$CachedPracticesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleEn => $composableBuilder(
    column: $table.titleEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleRu => $composableBuilder(
    column: $table.titleRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitleEn => $composableBuilder(
    column: $table.subtitleEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitleRu => $composableBuilder(
    column: $table.subtitleRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localAudioPath => $composableBuilder(
    column: $table.localAudioPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteAudioUrl => $composableBuilder(
    column: $table.remoteAudioUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedPracticesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPracticesTable> {
  $$CachedPracticesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleEn => $composableBuilder(
    column: $table.titleEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleRu => $composableBuilder(
    column: $table.titleRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitleEn => $composableBuilder(
    column: $table.subtitleEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitleRu => $composableBuilder(
    column: $table.subtitleRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localAudioPath => $composableBuilder(
    column: $table.localAudioPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteAudioUrl => $composableBuilder(
    column: $table.remoteAudioUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedPracticesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPracticesTable> {
  $$CachedPracticesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get titleEn =>
      $composableBuilder(column: $table.titleEn, builder: (column) => column);

  GeneratedColumn<String> get titleRu =>
      $composableBuilder(column: $table.titleRu, builder: (column) => column);

  GeneratedColumn<String> get subtitleEn => $composableBuilder(
    column: $table.subtitleEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subtitleRu => $composableBuilder(
    column: $table.subtitleRu,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<bool> get isPremium =>
      $composableBuilder(column: $table.isPremium, builder: (column) => column);

  GeneratedColumn<String> get localAudioPath => $composableBuilder(
    column: $table.localAudioPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteAudioUrl => $composableBuilder(
    column: $table.remoteAudioUrl,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedPracticesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedPracticesTable,
          CachedPractice,
          $$CachedPracticesTableFilterComposer,
          $$CachedPracticesTableOrderingComposer,
          $$CachedPracticesTableAnnotationComposer,
          $$CachedPracticesTableCreateCompanionBuilder,
          $$CachedPracticesTableUpdateCompanionBuilder,
          (
            CachedPractice,
            BaseReferences<
              _$AppDatabase,
              $CachedPracticesTable,
              CachedPractice
            >,
          ),
          CachedPractice,
          PrefetchHooks Function()
        > {
  $$CachedPracticesTableTableManager(
    _$AppDatabase db,
    $CachedPracticesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPracticesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPracticesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPracticesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> titleEn = const Value.absent(),
                Value<String> titleRu = const Value.absent(),
                Value<String> subtitleEn = const Value.absent(),
                Value<String> subtitleRu = const Value.absent(),
                Value<int> durationSec = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<bool> isPremium = const Value.absent(),
                Value<String?> localAudioPath = const Value.absent(),
                Value<String?> remoteAudioUrl = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedPracticesCompanion(
                id: id,
                category: category,
                titleEn: titleEn,
                titleRu: titleRu,
                subtitleEn: subtitleEn,
                subtitleRu: subtitleRu,
                durationSec: durationSec,
                iconKey: iconKey,
                isPremium: isPremium,
                localAudioPath: localAudioPath,
                remoteAudioUrl: remoteAudioUrl,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String category,
                required String titleEn,
                required String titleRu,
                Value<String> subtitleEn = const Value.absent(),
                Value<String> subtitleRu = const Value.absent(),
                required int durationSec,
                Value<String> iconKey = const Value.absent(),
                Value<bool> isPremium = const Value.absent(),
                Value<String?> localAudioPath = const Value.absent(),
                Value<String?> remoteAudioUrl = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedPracticesCompanion.insert(
                id: id,
                category: category,
                titleEn: titleEn,
                titleRu: titleRu,
                subtitleEn: subtitleEn,
                subtitleRu: subtitleRu,
                durationSec: durationSec,
                iconKey: iconKey,
                isPremium: isPremium,
                localAudioPath: localAudioPath,
                remoteAudioUrl: remoteAudioUrl,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedPracticesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedPracticesTable,
      CachedPractice,
      $$CachedPracticesTableFilterComposer,
      $$CachedPracticesTableOrderingComposer,
      $$CachedPracticesTableAnnotationComposer,
      $$CachedPracticesTableCreateCompanionBuilder,
      $$CachedPracticesTableUpdateCompanionBuilder,
      (
        CachedPractice,
        BaseReferences<_$AppDatabase, $CachedPracticesTable, CachedPractice>,
      ),
      CachedPractice,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MoodCheckinsTableTableManager get moodCheckins =>
      $$MoodCheckinsTableTableManager(_db, _db.moodCheckins);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
  $$OutboxSyncQueueTableTableManager get outboxSyncQueue =>
      $$OutboxSyncQueueTableTableManager(_db, _db.outboxSyncQueue);
  $$CachedPracticesTableTableManager get cachedPractices =>
      $$CachedPracticesTableTableManager(_db, _db.cachedPractices);
}
