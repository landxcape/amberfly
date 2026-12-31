import 'dart:convert';

import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/categories/data/data_sources/local_data_sources/categories_local_data_source.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

void main() {
  late AppDatabase db;
  late CategoriesLocalDataSourceImpl dataSource;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dataSource = CategoriesLocalDataSourceImpl(db, const Uuid());
  });

  tearDown(() async {
    await db.close();
  });

  test('local iconKey survives sync pulls and is never put in sync queue payload', () async {
    final created = await dataSource.createOfflineCategory(
      name: 'Coffee',
      color: 'DE9E62',
      notes: 'Morning brew',
      iconKey: 'local_cafe',
    );

    expect(created.iconKey, 'local_cafe');

    final queueRows = await db.select(db.syncQueue).get();
    expect(queueRows, hasLength(1));
    final payload = jsonDecode(queueRows.single.payloadJson) as Map<String, dynamic>;
    expect(payload.containsKey('iconKey'), isFalse);
    expect(payload.containsKey('icon_key'), isFalse);

    final afterSync = await dataSource.upsertRemoteCategories([
      {
        'id': created.id,
        'attributes': {
          'name': 'Coffee & Tea',
          'color': 'E29B82',
          'notes': 'Updated from server',
        },
      },
    ]);

    expect(afterSync, hasLength(1));
    expect(afterSync.single.name, 'Coffee & Tea');
    expect(afterSync.single.iconKey, 'local_cafe');
  });

  test('saveCategoryIcon clears local icon when set to null', () async {
    final synced = await dataSource.upsertRemoteCategories([
      {
        'id': 'cat-1',
        'attributes': {'name': 'Travel', 'color': '7EA5CC'},
      },
    ]);
    expect(synced.single.iconKey, isNull);

    await dataSource.saveCategoryIcon(id: 'cat-1', iconKey: 'flight');
    var list = await dataSource.getCategories();
    expect(list.single.iconKey, 'flight');

    await dataSource.saveCategoryIcon(id: 'cat-1', iconKey: null);
    list = await dataSource.getCategories();
    expect(list.single.iconKey, isNull);
  });

  test('updateLocalCategory updates Drift row and local iconKey together', () async {
    await dataSource.upsertRemoteCategories([
      {
        'id': 'cat-2',
        'attributes': {'name': 'Food', 'color': 'DE9E62'},
      },
    ]);

    final updated = await dataSource.updateLocalCategory(
      id: 'cat-2',
      name: 'Dining Out',
      color: 'D4939E',
      notes: 'Weekends',
      iconKey: 'restaurant',
    );

    expect(updated.name, 'Dining Out');
    expect(updated.color, 'D4939E');
    expect(updated.notes, 'Weekends');
    expect(updated.iconKey, 'restaurant');
  });

  test('updateLocalCategory updates pendingCreate syncQueue payload without iconKey', () async {
    final created = await dataSource.createOfflineCategory(
      name: 'Coffee',
      color: 'DE9E62',
      notes: 'Morning brew',
      iconKey: 'local_cafe',
    );

    final updated = await dataSource.updateLocalCategory(
      id: created.id,
      name: 'Coffee & Tea',
      color: null,
      notes: 'Afternoon break',
      iconKey: 'restaurant',
    );

    expect(updated.isPendingSync, isTrue);
    expect(updated.name, 'Coffee & Tea');
    expect(updated.color, isNull);
    expect(updated.notes, 'Afternoon break');
    expect(updated.iconKey, 'restaurant');

    final queueRows = await db.select(db.syncQueue).get();
    expect(queueRows, hasLength(1));
    final payload = jsonDecode(queueRows.single.payloadJson) as Map<String, dynamic>;
    expect(payload, {
      'name': 'Coffee & Tea',
      'notes': 'Afternoon break',
    });
    expect(payload.containsKey('color'), isFalse);
    expect(payload.containsKey('iconKey'), isFalse);
    expect(payload.containsKey('icon_key'), isFalse);
  });

  test('clamps name/notes and normalizes 6-hex color in offline create and queued update', () async {
    final created = await dataSource.createOfflineCategory(
      name: 'n' * 120,
      color: '#a1b2c3',
      notes: 'x' * 70000,
    );
    expect(created.name.length, 100);
    expect(created.color, 'a1b2c3');
    expect(created.notes!.length, 65535);

    await dataSource.upsertRemoteCategories([
      {
        'id': 'cat-sync',
        'attributes': {'name': 'Bills', 'color': '112233'},
      },
    ]);
    await dataSource.queueCategoryUpdate(
      id: 'cat-sync',
      name: 'Utilities',
      color: 'not-hex',
      notes: 'Monthly',
    );
    await dataSource.queueCategoryUpdate(
      id: 'cat-sync',
      name: 'Home Utilities',
      color: '#DDEEFF',
      notes: 'Updated',
    );

    final qRows = await (db.select(db.syncQueue)
          ..where((q) => q.entityLocalId.equals('cat-sync')))
        .get();
    expect(qRows, hasLength(1));
    expect(qRows.single.operation, 'pending_update');
    expect(qRows.single.remoteId, 'cat-sync');
    expect(jsonDecode(qRows.single.payloadJson), {
      'name': 'Home Utilities',
      'color': 'DDEEFF',
      'notes': 'Updated',
    });
  });
}
