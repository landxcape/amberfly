import 'dart:convert';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/categories/data/data_sources/local_data_sources/categories_local_data_source.dart';
import 'package:amberfly/features/categories/data/data_sources/remote_data_sources/categories_remote_data_source.dart';
import 'package:amberfly/features/categories/data/repositories/categories_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uuid/uuid.dart';

class _MockCategoriesRemoteDataSource extends Mock implements CategoriesRemoteDataSource {}

class _MockNetworkInfo extends Mock implements NetworkInfo {}

void main() {
  late AppDatabase db;
  late CategoriesLocalDataSourceImpl localDataSource;
  late _MockCategoriesRemoteDataSource remoteDataSource;
  late _MockNetworkInfo networkInfo;
  late CategoriesRepositoryImpl repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    localDataSource = CategoriesLocalDataSourceImpl(db, const Uuid());
    remoteDataSource = _MockCategoriesRemoteDataSource();
    networkInfo = _MockNetworkInfo();
    repository = CategoriesRepositoryImpl(remoteDataSource, localDataSource, networkInfo);
  });

  tearDown(() async {
    await db.close();
  });

  test('updateCategory skips remote PUT for pending-create category and updates queue payload', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);

    final created = await localDataSource.createOfflineCategory(
      name: 'Snacks',
      notes: 'Old note',
    );

    final result = await repository.updateCategory(
      id: created.id,
      name: 'Healthy Snacks',
      notes: 'New note',
      syncRemote: true,
    );

    result.fold(
      (error) => fail('Expected Right, got Left($error)'),
      (outcome) {
        expect(outcome.syncedRemote, isFalse);
        expect(outcome.category.name, 'Healthy Snacks');
        expect(outcome.category.notes, 'New note');
        expect(outcome.category.isPendingSync, isTrue);
      },
    );

    verifyNever(
      () => remoteDataSource.updateCategory(
        id: any(named: 'id'),
        name: any(named: 'name'),
        color: any(named: 'color'),
        notes: any(named: 'notes'),
      ),
    );

    final queueRows = await db.select(db.syncQueue).get();
    expect(queueRows, hasLength(1));
    final payload = jsonDecode(queueRows.single.payloadJson) as Map<String, dynamic>;
    expect(payload, {
      'name': 'Healthy Snacks',
      'notes': 'New note',
    });
  });

  test('createCategory and updateCategory reject over-limit name or notes', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);

    final longName = await repository.createCategory(name: 'a' * 101);
    expect(longName.isLeft(), isTrue);
    expect(longName.getLeft().toNullable(), isA<ValidationError>());

    final longNotes = await repository.createCategory(name: 'Ok', notes: 'n' * 65536);
    expect(longNotes.isLeft(), isTrue);
    expect(longNotes.getLeft().toNullable(), isA<ValidationError>());

    final updLongName = await repository.updateCategory(id: '1', name: 'a' * 101);
    expect(updLongName.isLeft(), isTrue);
    expect(updLongName.getLeft().toNullable(), isA<ValidationError>());
  });

  test('offline updates on synced category coalesce pendingUpdate and clear on online success', () async {
    await localDataSource.upsertRemoteCategories([
      {
        'id': '42',
        'attributes': {'name': 'Food', 'color': '112233'},
      },
    ]);
    when(() => networkInfo.isConnected).thenAnswer((_) async => false);

    final first = await repository.updateCategory(
      id: '42',
      name: 'Groceries',
      color: '#445566',
    );
    expect(first.isRight(), isTrue);
    first.fold((_) {}, (out) {
      expect(out.syncedRemote, isFalse);
      expect(out.category.isPendingSync, isTrue);
    });

    final second = await repository.updateCategory(
      id: '42',
      name: 'Weekly Groceries',
      color: '#AABBCC',
    );
    expect(second.isRight(), isTrue);
    final queueAfterOffline = await db.select(db.syncQueue).get();
    expect(queueAfterOffline, hasLength(1));
    expect(queueAfterOffline.single.operation, SyncStates.pendingUpdate);
    expect(queueAfterOffline.single.remoteId, '42');
    expect(jsonDecode(queueAfterOffline.single.payloadJson), {
      'name': 'Weekly Groceries',
      'color': 'AABBCC',
    });

    when(() => networkInfo.isConnected).thenAnswer((_) async => true);
    when(
      () => remoteDataSource.updateCategory(
        id: '42',
        name: 'Weekly Groceries',
        color: '#AABBCC',
        notes: null,
      ),
    ).thenAnswer(
      (_) async => {
        'id': '42',
        'attributes': {'name': 'Weekly Groceries', 'color': 'AABBCC'},
      },
    );

    final online = await repository.updateCategory(
      id: '42',
      name: 'Weekly Groceries',
      color: '#AABBCC',
    );
    expect(online.isRight(), isTrue);
    online.fold((_) {}, (out) => expect(out.syncedRemote, isTrue));
    expect(await db.select(db.syncQueue).get(), isEmpty);
  });
}
