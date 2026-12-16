import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hibiki/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('inserts and reads records across all Stage 1 Drift tables', () async {
    final now = DateTime.utc(2026, 12, 16, 10, 0);

    await db.into(db.moodCheckins).insert(
          MoodCheckinsCompanion.insert(
            id: 'chk-1',
            dateKey: '2026-12-16',
            emotion: 'calm',
            stressLevel: 24.5,
            resonanceScore: 76,
            recordedAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.journalEntries).insert(
          JournalEntriesCompanion.insert(
            id: 'note-1',
            title: const Value('Morning'),
            body: 'Calm breath before work.',
            linkedCheckinId: const Value('chk-1'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.outboxSyncQueue).insert(
          OutboxSyncQueueCompanion.insert(
            entityType: 'journal_entry',
            entityId: 'note-1',
            operation: 'CREATE',
            payloadJson: '{"id":"note-1"}',
            createdAt: now,
          ),
        );

    await db.into(db.cachedPractices).insert(
          CachedPracticesCompanion.insert(
            id: 'box-breathing',
            category: 'breathing',
            titleEn: 'Box Breathing',
            titleRu: 'Квадратное дыхание',
            durationSec: 180,
            updatedAt: now,
          ),
        );

    final checkins = await db.select(db.moodCheckins).get();
    final notes = await db.select(db.journalEntries).get();
    final outbox = await db.select(db.outboxSyncQueue).get();
    final practices = await db.select(db.cachedPractices).get();

    expect(checkins, hasLength(1));
    expect(checkins.single.emotion, 'calm');
    expect(notes, hasLength(1));
    expect(notes.single.linkedCheckinId, 'chk-1');
    expect(outbox, hasLength(1));
    expect(outbox.single.operation, 'CREATE');
    expect(practices, hasLength(1));
    expect(practices.single.titleRu, 'Квадратное дыхание');
  });
}
