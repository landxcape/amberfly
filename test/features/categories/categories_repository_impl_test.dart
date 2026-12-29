import 'dart:convert';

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
}
