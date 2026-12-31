import 'dart:async';
import 'dart:io';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/features/sync/data/data_sources/local_data_sources/sync_local_data_source.dart';
import 'package:amberfly/features/sync/data/data_sources/remote_data_sources/sync_remote_data_source.dart';
import 'package:amberfly/features/sync/data/models/sync_mappers.dart';
import 'package:amberfly/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSyncRemoteDataSource extends Mock implements SyncRemoteDataSource {}

class MockNetworkInfo extends Mock implements NetworkInfo {}

class MockSecureStorage extends Mock implements SecureStorage {}

Map<String, dynamic> _emptyPage() => <String, dynamic>{
      'data': <Map<String, dynamic>>[],
      'meta': <String, dynamic>{
        'pagination': <String, dynamic>{'total_pages': 1},
      },
    };

void main() {
  setUpAll(() {
    registerFallbackValue(Duration.zero);
  });

  late AppDatabase db;
  late SyncLocalDataSourceImpl local;
  late MockSyncRemoteDataSource remote;
  late MockNetworkInfo networkInfo;
  late MockSecureStorage secureStorage;
  late SyncRepositoryImpl repo;

  final now = DateTime.utc(2026, 12, 25, 10);

  void stubEmptyPull() {
    when(() => remote.getCurrencies(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getAccounts(type: any(named: 'type'), page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getCategories(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getBudgets(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
        start: any(named: 'start'),
        end: any(named: 'end'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getBudgetLimits(
        start: any(named: 'start'),
        end: any(named: 'end'),
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getBills(
        start: any(named: 'start'),
        end: any(named: 'end'),
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getPiggyBanks(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getTags(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getLinkTypes(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getTransactionLinks(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getAttachments(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => _emptyPage());
    when(
      () => remote.getTransactions(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
        start: any(named: 'start'),
        end: any(named: 'end'),
        type: any(named: 'type'),
      ),
    ).thenAnswer((_) async => _emptyPage());
  }

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    local = SyncLocalDataSourceImpl(db);
    remote = MockSyncRemoteDataSource();
    networkInfo = MockNetworkInfo();
    secureStorage = MockSecureStorage();
    repo = SyncRepositoryImpl(remote, local, networkInfo, secureStorage);

    when(() => secureStorage.read(StorageKeys.serverUrl))
        .thenAnswer((_) async => 'https://firefly.example.com');
    when(() => secureStorage.read(StorageKeys.personalAccessToken))
        .thenAnswer((_) async => 'test-pat-token');
    when(() => remote.getAbout(timeout: any(named: 'timeout'))).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <String, dynamic>{'version': '6.7.23', 'api_version': '6.7.8'},
      },
    );
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);
    when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => true);
    stubEmptyPull();
  });

  tearDown(() async {
    await db.close();
  });

  test('external_id dedupe skips duplicate POST and captures remote ids', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ext-1',
            externalId: const Value('ext-1'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 1250,
            currencyCode: 'USD',
            currencySymbol: r'$',
            sourceId: const Value('1'),
            sourceName: const Value('Checking'),
            destinationName: const Value('Cafe'),
            description: 'Latte',
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-create-1',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'ext-1',
            operation: SyncStates.pendingCreate,
            payloadJson: '{"description":"Latte"}',
            externalId: const Value('ext-1'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.searchTransactionsByExternalId('ext-1')).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': '99',
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': '456',
                  'external_id': 'ext-1',
                },
              ],
            },
          },
        ],
      },
    );

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    final summary = result.getOrElse((_) => throw StateError('unexpected left'));
    expect(summary.pushed, 1);
    expect(summary.failed, 0);
    expect(summary.wasOffline, isFalse);

    verifyNever(() => remote.createTransaction(any()));

    final tx = await local.getTransactionByLocalId('ext-1');
    expect(tx, isNotNull);
    expect(tx!.syncState, SyncStates.synced);
    expect(tx.remoteId, '99');
    expect(tx.transactionJournalId, '456');

    final queueItem = await local.getQueueItemById('q-create-1');
    expect(queueItem!.status, SyncQueueStatus.completed);
    expect(queueItem.remoteId, '99');
    expect(queueItem.transactionJournalId, '456');
  });

  test('pending_create posts exact decimal string and error_if_duplicate_hash false when no dedupe match', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ext-new',
            externalId: const Value('ext-new'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 1995,
            currencyCode: 'USD',
            currencySymbol: r'$',
            sourceId: const Value('1'),
            destinationName: const Value('Market'),
            description: 'Groceries',
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-create-new',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'ext-new',
            operation: SyncStates.pendingCreate,
            payloadJson: '{"description":"Groceries"}',
            externalId: const Value('ext-new'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.searchTransactionsByExternalId('ext-new')).thenAnswer((_) async => _emptyPage());
    Map<String, dynamic>? capturedBody;
    when(() => remote.createTransaction(any())).thenAnswer((invocation) async {
      capturedBody = invocation.positionalArguments.first as Map<String, dynamic>;
      return <String, dynamic>{
        'data': <String, dynamic>{
          'id': '120',
          'attributes': <String, dynamic>{
            'transactions': <Map<String, dynamic>>[
              <String, dynamic>{
                'transaction_journal_id': '789',
                'external_id': 'ext-new',
              },
            ],
          },
        },
      };
    });

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    expect(capturedBody, isNotNull);
    expect(capturedBody!['error_if_duplicate_hash'], isFalse);
    expect(capturedBody!['apply_rules'], isTrue);
    expect(capturedBody!['fire_webhooks'], isFalse);
    final splits = capturedBody!['transactions'] as List<dynamic>;
    final split = splits.first as Map<String, dynamic>;
    expect(split['amount'], '19.95');
    expect(split['external_id'], 'ext-new');
    expect(split['source_id'], '1');
    expect(split['destination_name'], 'Market');
  });

  test('PUT update includes transaction_journal_id and preserves external_id across type changes', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ext-edit',
            externalId: const Value('ext-edit'),
            remoteId: const Value('55'),
            transactionJournalId: const Value('321'),
            type: TransactionTypes.transfer,
            date: now,
            amountMinor: 5000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            sourceId: const Value('1'),
            destinationId: const Value('2'),
            description: 'Moved to savings',
            syncState: const Value(SyncStates.pendingUpdate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-upd-1',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'ext-edit',
            operation: SyncStates.pendingUpdate,
            payloadJson: '{"description":"Moved to savings"}',
            externalId: const Value('ext-edit'),
            remoteId: const Value('55'),
            transactionJournalId: const Value('321'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    Map<String, dynamic>? capturedBody;
    when(() => remote.updateTransaction('55', any())).thenAnswer((invocation) async {
      capturedBody = invocation.positionalArguments[1] as Map<String, dynamic>;
      return <String, dynamic>{
        'data': <String, dynamic>{
          'id': '55',
          'attributes': <String, dynamic>{
            'transactions': <Map<String, dynamic>>[
              <String, dynamic>{
                'transaction_journal_id': '321',
                'external_id': 'ext-edit',
              },
            ],
          },
        },
      };
    });

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    expect(capturedBody, isNotNull);
    final split = (capturedBody!['transactions'] as List<dynamic>).first as Map<String, dynamic>;
    expect(split['transaction_journal_id'], '321');
    expect(split['external_id'], 'ext-edit');
    expect(split['type'], TransactionTypes.transfer);
    expect(split['amount'], '50.00');

    final tx = await local.getTransactionByLocalId('ext-edit');
    expect(tx!.syncState, SyncStates.synced);
    expect(tx.externalId, 'ext-edit');
  });

  test('pull reconciliation never overwrites dirty local rows and preserves account_meta', () async {
    // Seed an account with local reserve metadata.
    await db.into(db.accounts).insert(
          AccountsCompanion.insert(
            id: 'acc-1',
            name: 'Old Name',
            type: FireflyAccountTypes.asset,
            currencyCode: 'USD',
            currencySymbol: r'$',
          ),
        );
    await db.into(db.accountMeta).insert(
          AccountMetaCompanion.insert(
            accountId: 'acc-1',
            localRole: const Value('spending_hub'),
            reserveMinor: const Value(25000),
            updatedAt: now,
          ),
        );

    // Dirty local transaction matching remoteId 200.
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'dirty-1',
            externalId: const Value('ext-dirty-1'),
            remoteId: const Value('200'),
            transactionJournalId: const Value('900'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 4200,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Local edited description',
            syncState: const Value(SyncStates.failed),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.getAccounts(type: 'all', page: 1, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'acc-1',
            'attributes': <String, dynamic>{
              'name': 'Renamed Checking',
              'type': 'asset',
              'currency_code': 'USD',
              'currency_symbol': r'$',
              'currency_decimal_places': 2,
              'current_balance': '150.00',
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );

    when(() => remote.getTransactions(page: 1, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': '200',
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': '900',
                  'external_id': 'ext-dirty-1',
                  'type': 'withdrawal',
                  'date': now.toIso8601String(),
                  'amount': '99.00',
                  'currency_code': 'USD',
                  'currency_symbol': r'$',
                  'currency_decimal_places': 2,
                  'description': 'Stale server value',
                },
              ],
            },
          },
          <String, dynamic>{
            'id': '201',
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': '901',
                  'type': 'deposit',
                  'date': now.toIso8601String(),
                  'amount': '250.00',
                  'currency_code': 'USD',
                  'currency_symbol': r'$',
                  'currency_decimal_places': 2,
                  'description': 'Clean server deposit',
                },
              ],
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);

    final dirtyTx = await local.getTransactionByLocalId('dirty-1');
    expect(dirtyTx!.description, 'Local edited description');
    expect(dirtyTx.amountMinor, 4200);
    expect(dirtyTx.syncState, SyncStates.failed);

    final pulledTx = await local.getTransactionByLocalId('ff_201_901');
    expect(pulledTx, isNotNull);
    expect(pulledTx!.amountMinor, 25000);
    expect(pulledTx.syncState, SyncStates.synced);

    final updatedAccount = await (db.select(db.accounts)..where((t) => t.id.equals('acc-1'))).getSingle();
    expect(updatedAccount.name, 'Renamed Checking');
    expect(updatedAccount.currentBalanceMinor, 15000);

    final meta = await (db.select(db.accountMeta)..where((t) => t.accountId.equals('acc-1'))).getSingleOrNull();
    expect(meta, isNotNull);
    expect(meta!.localRole, 'spending_hub');
    expect(meta.reserveMinor, 25000);
  });

  test('transient offline error leaves queue item pending calmly', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ext-off',
            externalId: const Value('ext-off'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 500,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Bus fare',
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-off-1',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'ext-off',
            operation: SyncStates.pendingCreate,
            payloadJson: '{"description":"Bus fare"}',
            externalId: const Value('ext-off'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.searchTransactionsByExternalId('ext-off')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/search/transactions'),
        type: DioExceptionType.connectionError,
      ),
    );

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    final summary = result.getOrElse((_) => throw StateError('unexpected left'));
    expect(summary.wasOffline, isTrue);
    expect(summary.failed, 0);
    expect(summary.pushed, 0);

    final queueItem = await local.getQueueItemById('q-off-1');
    expect(queueItem!.status, SyncQueueStatus.pending);
    expect(queueItem.attempts, 1);

    final tx = await local.getTransactionByLocalId('ext-off');
    expect(tx!.syncState, SyncStates.pendingCreate);

    verifyNever(() => remote.getCurrencies(page: any(named: 'page'), limit: any(named: 'limit')));
  });

  test('pending_delete treats server 404 as success and hard-deletes local tombstone', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ext-del',
            externalId: const Value('ext-del'),
            remoteId: const Value('77'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 300,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Deleted item',
            isDeleted: const Value(true),
            syncState: const Value(SyncStates.pendingDelete),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-del-1',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'ext-del',
            operation: SyncStates.pendingDelete,
            payloadJson: '{}',
            remoteId: const Value('77'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.deleteTransaction('77')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/transactions/77'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/transactions/77'),
          statusCode: 404,
        ),
        type: DioExceptionType.badResponse,
      ),
    );

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    final summary = result.getOrElse((_) => throw StateError('unexpected left'));
    expect(summary.pushed, 1);
    expect(summary.failed, 0);

    final tx = await local.getTransactionByLocalId('ext-del');
    expect(tx, isNull);
    final queueItem = await local.getQueueItemById('q-del-1');
    expect(queueItem!.status, SyncQueueStatus.completed);
  });

  test('pullTransactions fetches all pages beyond 5 and persists >250 rows', () async {
    const totalPages = 7;
    const perPage = 50;
    const lastPageCount = 5;
    const expectedTotal = (totalPages - 1) * perPage + lastPageCount;

    when(() => remote.getTransactions(page: any(named: 'page'), limit: 50)).thenAnswer((invocation) async {
      final page = invocation.namedArguments[#page] as int;
      final count = page < totalPages ? perPage : lastPageCount;
      final startId = (page - 1) * perPage + 1;
      return <String, dynamic>{
        'data': List<Map<String, dynamic>>.generate(count, (i) {
          final id = '${startId + i}';
          return <String, dynamic>{
            'id': id,
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': 'j-$id',
                  'type': 'withdrawal',
                  'date': now.toIso8601String(),
                  'amount': '10.00',
                  'currency_code': 'USD',
                  'currency_symbol': r'$',
                  'currency_decimal_places': 2,
                  'description': 'Tx $id',
                },
              ],
            },
          };
        }),
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': totalPages},
        },
      };
    });

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    final summary = result.getOrElse((_) => throw StateError('unexpected left'));
    expect(summary.pulled, expectedTotal);

    final stored = await db.select(db.transactions).get();
    expect(stored.length, expectedTotal);
    verify(() => remote.getTransactions(page: 7, limit: 50)).called(1);
    verifyNever(() => remote.getTransactions(page: 8, limit: 50));
  });

  test('pullTransactions stops cleanly when a page returns empty items', () async {
    when(() => remote.getTransactions(page: 1, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': '1',
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': 'j-1',
                  'type': 'withdrawal',
                  'date': now.toIso8601String(),
                  'amount': '10.00',
                  'currency_code': 'USD',
                  'currency_symbol': r'$',
                  'currency_decimal_places': 2,
                  'description': 'Tx 1',
                },
              ],
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 10},
        },
      },
    );
    when(() => remote.getTransactions(page: 2, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 10},
        },
      },
    );

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    final summary = result.getOrElse((_) => throw StateError('unexpected left'));
    expect(summary.pulled, 1);

    final stored = await db.select(db.transactions).get();
    expect(stored.length, 1);
    verify(() => remote.getTransactions(page: 1, limit: 50)).called(1);
    verify(() => remote.getTransactions(page: 2, limit: 50)).called(1);
    verifyNever(() => remote.getTransactions(page: 3, limit: 50));
  });

  test('concurrent runSync calls share single-flight future and preserve wasOffline', () async {
    final gate = Completer<Map<String, dynamic>>();
    when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => false);
    when(() => remote.getAbout(timeout: any(named: 'timeout'))).thenAnswer((_) => gate.future);

    final firstRun = repo.runSync();
    final secondRun = repo.runSync();

    final midStatus = await repo.getStatus();
    expect(midStatus.isRight(), isTrue);
    expect(midStatus.getOrElse((_) => throw StateError('unexpected left')).isSyncing, isTrue);

    gate.completeError(
      DioException(
        requestOptions: RequestOptions(path: '/about'),
        type: DioExceptionType.connectionError,
      ),
    );

    final results = await Future.wait([firstRun, secondRun]);
    for (final res in results) {
      expect(res.isRight(), isTrue);
      final summary = res.getOrElse((_) => throw StateError('unexpected left'));
      expect(summary.wasOffline, isTrue);
      expect(summary.reachability, ServerReachability.offline);
    }

    final postStatus = await repo.getStatus();
    expect(postStatus.getOrElse((_) => throw StateError('unexpected left')).isSyncing, isFalse);
    verifyNever(() => remote.getCurrencies(page: any(named: 'page'), limit: any(named: 'limit')));
  });

  group('server reachability classification', () {
    test('reports notConfigured when server URL or PAT is missing', () async {
      when(() => secureStorage.read(StorageKeys.personalAccessToken)).thenAnswer((_) async => '');
      final status = (await repo.getStatus()).getOrElse((_) => throw StateError('unexpected'));
      expect(status.reachability, ServerReachability.notConfigured);
      expect(status.isOnline, isFalse);
      final res = (await repo.runSync()).getOrElse((_) => throw StateError('unexpected'));
      expect(res.reachability, ServerReachability.notConfigured);
    });

    test('reports reachable on LAN even when hasInternetAccess is false', () async {
      when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => false);
      final res = (await repo.runSync()).getOrElse((_) => throw StateError('unexpected'));
      expect(res.reachability, ServerReachability.reachable);
      expect(res.wasOffline, isFalse);
      final status = (await repo.getStatus()).getOrElse((_) => throw StateError('unexpected'));
      expect(status.reachability, ServerReachability.reachable);
      expect(status.isOnline, isTrue);
    });

    test('reports serverUnreachable on HTTP 502 even when hasInternetAccess is false', () async {
      when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => false);
      when(() => remote.getAbout(timeout: any(named: 'timeout'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/about'),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: '/about'),
            statusCode: 502,
          ),
        ),
      );
      final res = (await repo.runSync()).getOrElse((_) => throw StateError('unexpected'));
      expect(res.reachability, ServerReachability.serverUnreachable);
      expect(res.statusCode, 502);
      expect(res.wasOffline, isTrue);
    });

    test('reports serverUnreachable on connection refused without internet', () async {
      when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => false);
      when(() => remote.getAbout(timeout: any(named: 'timeout'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/about'),
          type: DioExceptionType.connectionError,
          error: const SocketException('Connection refused'),
        ),
      );
      final res = (await repo.runSync()).getOrElse((_) => throw StateError('unexpected'));
      expect(res.reachability, ServerReachability.serverUnreachable);
      expect(res.wasOffline, isTrue);
    });

    test('reports serverUnreachable on timeout when device has internet', () async {
      when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => true);
      when(() => remote.getAbout(timeout: any(named: 'timeout'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/about'),
          type: DioExceptionType.connectionTimeout,
        ),
      );
      final res = (await repo.runSync()).getOrElse((_) => throw StateError('unexpected'));
      expect(res.reachability, ServerReachability.serverUnreachable);
    });

    test('reports offline on timeout when device has no internet', () async {
      when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => false);
      when(() => remote.getAbout(timeout: any(named: 'timeout'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/about'),
          type: DioExceptionType.connectionTimeout,
        ),
      );
      final res = (await repo.runSync()).getOrElse((_) => throw StateError('unexpected'));
      expect(res.reachability, ServerReachability.offline);
    });

    test('reports authFailed on HTTP 401 and skips push/pull', () async {
      when(() => remote.getAbout(timeout: any(named: 'timeout'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/about'),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: '/about'),
            statusCode: 401,
          ),
        ),
      );
      final res = (await repo.runSync()).getOrElse((_) => throw StateError('unexpected'));
      expect(res.reachability, ServerReachability.authFailed);
      expect(res.statusCode, 401);
      expect(res.wasOffline, isFalse);
      verifyNever(() => remote.getCurrencies(page: any(named: 'page'), limit: any(named: 'limit')));
    });
  });

  test('pending category create dedupes against existing remote category without double-POST', () async {
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(
            id: 'cat-temp',
            name: 'Coffee',
          ),
        );
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'tx-cat-1',
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 450,
            currencyCode: 'USD',
            currencySymbol: r'$',
            categoryId: const Value('cat-temp'),
            categoryName: const Value('Coffee'),
            description: 'Espresso',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-cat-1',
            entityType: SyncEntityTypes.category,
            entityLocalId: 'cat-temp',
            operation: SyncStates.pendingCreate,
            payloadJson: '{"name":"Coffee"}',
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.getCategories(page: 1, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': '42',
            'attributes': <String, dynamic>{'name': '  coffee  '},
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    final summary = result.getOrElse((_) => throw StateError('unexpected left'));
    expect(summary.pushed, 1);
    expect(summary.failed, 0);

    verifyNever(() => remote.createCategory(any()));

    final tempCat = await (db.select(db.categories)..where((t) => t.id.equals('cat-temp'))).getSingleOrNull();
    expect(tempCat, isNull);
    final remoteCat = await (db.select(db.categories)..where((t) => t.id.equals('42'))).getSingleOrNull();
    expect(remoteCat, isNotNull);

    final tx = await local.getTransactionByLocalId('tx-cat-1');
    expect(tx!.categoryId, '42');
    expect(tx.categoryName, '  coffee  ');

    final queueItem = await local.getQueueItemById('q-cat-1');
    expect(queueItem!.status, SyncQueueStatus.completed);
    expect(queueItem.remoteId, '42');
  });

  test('completeTransactionSync atomically marks transaction synced and queue completed', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'atomic-tx-1',
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 1000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Atomic check',
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-atomic-1',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'atomic-tx-1',
            operation: SyncStates.pendingCreate,
            payloadJson: '{}',
            createdAt: now,
            updatedAt: now,
          ),
        );

    await local.completeTransactionSync(
      queueItemId: 'q-atomic-1',
      localId: 'atomic-tx-1',
      remoteId: '300',
      transactionJournalId: '600',
    );

    final tx = await local.getTransactionByLocalId('atomic-tx-1');
    expect(tx!.syncState, SyncStates.synced);
    expect(tx.remoteId, '300');
    expect(tx.transactionJournalId, '600');

    final queueItem = await local.getQueueItemById('q-atomic-1');
    expect(queueItem!.status, SyncQueueStatus.completed);
    expect(queueItem.remoteId, '300');
    expect(queueItem.transactionJournalId, '600');
  });

  test('pulls budgets and budget limits with minor units and prunes stale remote rows cleanly', () async {
    await db.into(db.budgets).insert(
          BudgetsCompanion.insert(
            id: 'b-stale',
            name: 'Deleted Remote Budget',
          ),
        );
    // In-range stale limit (should be pruned) and out-of-range historical limit (should be kept).
    final inRangeStart = DateTime.utc(now.year, now.month, 1);
    final inRangeEnd = DateTime.utc(now.year, now.month + 1, 0);
    final oldStart = DateTime.utc(now.year - 2, 1, 1);
    final oldEnd = DateTime.utc(now.year - 2, 1, 31);
    await db.into(db.budgetLimits).insert(
          BudgetLimitsCompanion.insert(
            id: 'bl-stale',
            budgetId: 'b-stale',
            start: inRangeStart,
            end: inRangeEnd,
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 10000,
          ),
        );
    await db.into(db.budgetLimits).insert(
          BudgetLimitsCompanion.insert(
            id: 'bl-old',
            budgetId: 'b-1',
            start: oldStart,
            end: oldEnd,
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 25000,
          ),
        );

    when(
      () => remote.getBudgets(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
        start: any(named: 'start'),
        end: any(named: 'end'),
      ),
    ).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'b-1',
            'attributes': <String, dynamic>{
              'name': 'Groceries',
              'active': true,
              'order': 2,
              'notes': 'Monthly food',
              'auto_budget_type': 'reset',
              'auto_budget_period': 'monthly',
              'updated_at': '2026-12-01T00:00:00+00:00',
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );

    String? capturedStart;
    String? capturedEnd;
    when(
      () => remote.getBudgetLimits(
        start: any(named: 'start'),
        end: any(named: 'end'),
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((inv) async {
      capturedStart = inv.namedArguments[#start] as String?;
      capturedEnd = inv.namedArguments[#end] as String?;
      return <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'bl-1',
            'attributes': <String, dynamic>{
              'budget_id': 'b-1',
              'start': '${DateTime.now().toUtc().year}-${DateTime.now().toUtc().month.toString().padLeft(2, '0')}-01T00:00:00+00:00',
              'end': '${DateTime.now().toUtc().year}-${DateTime.now().toUtc().month.toString().padLeft(2, '0')}-28T23:59:59+00:00',
              'currency_code': 'EUR',
              'currency_symbol': '€',
              'currency_decimal_places': 2,
              'amount': '350.50',
              'pc_amount': '380.25',
              'primary_currency_code': 'USD',
              'primary_currency_symbol': r'$',
              'primary_currency_decimal_places': 2,
              'period': 'monthly',
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      };
    });

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    expect(capturedStart, matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
    expect(capturedEnd, matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));

    final budgets = await db.select(db.budgets).get();
    expect(budgets.map((b) => b.id).toList(), <String>['b-1']);
    expect(budgets.first.name, 'Groceries');
    expect(budgets.first.order, 2);
    expect(budgets.first.autoBudgetType, 'reset');
    expect(budgets.first.autoBudgetPeriod, 'monthly');

    final limits = await db.select(db.budgetLimits).get();
    final ids = limits.map((l) => l.id).toSet();
    expect(ids, containsAll(<String>['bl-1', 'bl-old']));
    expect(ids, isNot(contains('bl-stale')));
    final bl1 = limits.firstWhere((l) => l.id == 'bl-1');
    expect(bl1.amountMinor, 35050);
    expect(bl1.pcAmountMinor, 38025);
    expect(bl1.primaryCurrencyCode, 'USD');
  });

  test('SyncMappers maps budget_id/budget_name on pull and follows POST vs PUT rules', () {
    final mapped = SyncMappers.mapRemoteTransaction(
      <String, dynamic>{
        'id': '500',
        'attributes': <String, dynamic>{
          'transactions': <Map<String, dynamic>>[
            <String, dynamic>{
              'transaction_journal_id': '600',
              'type': 'withdrawal',
              'date': '2026-12-01T12:00:00+00:00',
              'amount': '45.00',
              'currency_code': 'USD',
              'currency_symbol': r'$',
              'currency_decimal_places': 2,
              'description': 'Market',
              'budget_id': '7',
              'budget_name': 'Groceries',
            },
          ],
        },
      },
      now: now,
    );
    expect(mapped, isNotNull);
    expect(mapped!.budgetId.value, '7');
    expect(mapped.budgetName.value, 'Groceries');

    Transaction makeTx({String? budgetId, String? budgetName}) => Transaction(
          localId: 'l1',
          type: TransactionTypes.withdrawal,
          date: now,
          amountMinor: 1000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currencyDecimalPlaces: 2,
          description: 'Test',
          reconciled: false,
          isDeleted: false,
          splitCount: 1,
          syncState: SyncStates.pendingCreate,
          createdAt: now,
          updatedAt: now,
          budgetId: budgetId,
          budgetName: budgetName,
        );

    final createEmpty = SyncMappers.buildTransactionCreateBody(
      tx: makeTx(budgetId: '  ', budgetName: ''),
      externalId: 'ext-1',
    );
    final createEmptySplit = (createEmpty['transactions'] as List).first as Map<String, dynamic>;
    expect(createEmptySplit.containsKey('budget_id'), isFalse);
    expect(createEmptySplit.containsKey('budget_name'), isFalse);

    final createWithId = SyncMappers.buildTransactionCreateBody(
      tx: makeTx(budgetId: '7', budgetName: 'Groceries'),
      externalId: 'ext-1',
    );
    final createWithIdSplit = (createWithId['transactions'] as List).first as Map<String, dynamic>;
    expect(createWithIdSplit['budget_id'], '7');
    expect(createWithIdSplit.containsKey('budget_name'), isFalse);

    final createWithNameOnly = SyncMappers.buildTransactionCreateBody(
      tx: makeTx(budgetName: 'Groceries'),
      externalId: 'ext-1',
    );
    final createWithNameSplit = (createWithNameOnly['transactions'] as List).first as Map<String, dynamic>;
    expect(createWithNameSplit.containsKey('budget_id'), isFalse);
    expect(createWithNameSplit['budget_name'], 'Groceries');

    final updateClear = SyncMappers.buildTransactionUpdateBody(
      tx: makeTx(),
      transactionJournalId: '600',
      externalId: 'ext-1',
    );
    final updateClearSplit = (updateClear['transactions'] as List).first as Map<String, dynamic>;
    expect(updateClearSplit.containsKey('budget_id'), isTrue);
    expect(updateClearSplit['budget_id'], isNull);
    expect(updateClearSplit.containsKey('budget_name'), isFalse);
  });

  test('mapBudgetLimit stores UTC midnight calendar dates across +00:00 and +05:30 offsets', () {
    final novUtc = SyncMappers.mapBudgetLimit(
      <String, dynamic>{
        'id': 'bl-nov',
        'attributes': <String, dynamic>{
          'budget_id': 'b-1',
          'start': '2026-11-01T00:00:00+00:00',
          'end': '2026-11-30T23:59:59+00:00',
          'currency_code': 'NPR',
          'currency_symbol': 'Rs',
          'currency_decimal_places': 2,
          'amount': '1000.00',
        },
      },
      now,
    );
    expect(novUtc, isNotNull);
    expect(novUtc!.start.value, DateTime.utc(2026, 11, 1));
    expect(novUtc.end.value, DateTime.utc(2026, 11, 30));

    final decNpt = SyncMappers.mapBudgetLimit(
      <String, dynamic>{
        'id': 'bl-dec',
        'attributes': <String, dynamic>{
          'budget_id': 'b-1',
          'start': '2026-12-01T00:00:00+05:30',
          'end': '2026-12-31T23:59:59+05:30',
          'currency_code': 'NPR',
          'currency_symbol': 'Rs',
          'currency_decimal_places': 2,
          'amount': '1200.00',
        },
      },
      now,
    );
    expect(decNpt, isNotNull);
    expect(decNpt!.start.value, DateTime.utc(2026, 12, 1));
    expect(decNpt.end.value, DateTime.utc(2026, 12, 31));
  });

  test('formatLocalIsoWithOffset emits ISO-8601 local timestamp with ±HH:MM offset', () {
    final formatted = SyncMappers.formatLocalIsoWithOffset(DateTime.utc(2026, 12, 25, 18, 30, 45));
    expect(
      formatted,
      matches(RegExp(r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}[+-]\d{2}:\d{2}$')),
    );
  });

  test('clean full sweep prunes stale accounts, categories, and synced transactions with dirty guards', () async {
    // Accounts: acc-keep (remote), acc-dirty (protected by pending tx), acc-stale (pruned).
    await db.into(db.accounts).insert(
          AccountsCompanion.insert(
            id: 'acc-keep',
            name: 'Keep',
            type: FireflyAccountTypes.asset,
            currencyCode: 'USD',
            currencySymbol: r'$',
          ),
        );
    await db.into(db.accounts).insert(
          AccountsCompanion.insert(
            id: 'acc-dirty',
            name: 'Protected',
            type: FireflyAccountTypes.asset,
            currencyCode: 'USD',
            currencySymbol: r'$',
          ),
        );
    await db.into(db.accounts).insert(
          AccountsCompanion.insert(
            id: 'acc-stale',
            name: 'Stale',
            type: FireflyAccountTypes.asset,
            currencyCode: 'USD',
            currencySymbol: r'$',
          ),
        );

    // Categories: cat-keep (remote), local_1 (temp prefix), cat-pending (queued), cat-stale (pruned).
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(id: 'cat-keep', name: 'Keep', syncedAt: Value(now)),
        );
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(id: 'local_1', name: 'Local Temp', syncedAt: Value(now)),
        );
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(id: 'cat-pending', name: 'Queued', syncedAt: Value(now)),
        );
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(id: 'cat-stale', name: 'Stale', syncedAt: Value(now)),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-cat-prot',
            entityType: SyncEntityTypes.category,
            entityLocalId: 'cat-pending',
            operation: SyncStates.pendingCreate,
            payloadJson: '{"name":"Queued"}',
            status: const Value(SyncQueueStatus.failed),
            createdAt: now,
            updatedAt: now,
          ),
        );

    // Transactions: tx-keep (remote), tx-stale (synced + remoteId, pruned),
    // tx-dirty (pending, protected + protects acc-dirty), tx-local-only (no remoteId, kept).
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ff_1_j1',
            remoteId: const Value('1'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 100,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Keep',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ff_999_j999',
            remoteId: const Value('999'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 200,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Stale',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'tx-dirty',
            remoteId: const Value('888'),
            sourceId: const Value('acc-dirty'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 300,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Dirty',
            syncState: const Value(SyncStates.failed),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'tx-local-only',
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 400,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'No remoteId',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.getAccounts(type: 'all', page: 1, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'acc-keep',
            'attributes': <String, dynamic>{
              'name': 'Keep',
              'type': 'asset',
              'currency_code': 'USD',
              'currency_symbol': r'$',
              'currency_decimal_places': 2,
              'current_balance': '10.00',
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );
    when(() => remote.getCategories(page: 1, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'cat-keep',
            'attributes': <String, dynamic>{'name': 'Keep'},
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );
    when(() => remote.getTransactions(page: 1, limit: 50)).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': '1',
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': 'j1',
                  'type': 'withdrawal',
                  'date': now.toIso8601String(),
                  'amount': '1.00',
                  'currency_code': 'USD',
                  'currency_symbol': r'$',
                  'currency_decimal_places': 2,
                  'description': 'Keep',
                },
              ],
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );

    final result = await repo.runSync(full: true);
    expect(result.isRight(), isTrue);

    final accounts = (await db.select(db.accounts).get()).map((a) => a.id).toSet();
    expect(accounts, <String>{'acc-keep', 'acc-dirty'});

    final categories = (await db.select(db.categories).get()).map((c) => c.id).toSet();
    expect(categories, <String>{'cat-keep', 'local_1', 'cat-pending'});

    final txs = (await db.select(db.transactions).get()).map((t) => t.localId).toSet();
    expect(txs, <String>{'ff_1_j1', 'tx-dirty', 'tx-local-only'});

    expect(await local.getSetting(StorageKeys.lastFullSyncAt), isNotNull);
  });

  test('partial transaction pull with duplicate page skips pruning and does not update lastFullSyncAt', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ff_999_j999',
            remoteId: const Value('999'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 200,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Keep on partial',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );

    final dupPage = <String, dynamic>{
      'data': <Map<String, dynamic>>[
        <String, dynamic>{
          'id': '1',
          'attributes': <String, dynamic>{
            'transactions': <Map<String, dynamic>>[
              <String, dynamic>{
                'transaction_journal_id': 'j1',
                'type': 'withdrawal',
                'date': now.toIso8601String(),
                'amount': '1.00',
                'currency_code': 'USD',
                'currency_symbol': r'$',
                'currency_decimal_places': 2,
                'description': 'Dup',
              },
            ],
          },
        },
      ],
      'meta': <String, dynamic>{
        'pagination': <String, dynamic>{'total_pages': 3},
      },
    };
    when(() => remote.getTransactions(page: 1, limit: 50)).thenAnswer((_) async => dupPage);
    when(() => remote.getTransactions(page: 2, limit: 50)).thenAnswer((_) async => dupPage);

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);

    expect(await local.getTransactionByLocalId('ff_999_j999'), isNotNull);
    expect(await local.getSetting(StorageKeys.lastFullSyncAt), isNull);
  });

  test('two-tier pull uses incremental start window when lastFullSyncAt is fresh and skips pruning', () async {
    final recent = DateTime.now().toUtc().subtract(const Duration(hours: 2));
    await local.setSetting(StorageKeys.lastFullSyncAt, recent.toIso8601String());
    await local.setSetting(StorageKeys.lastSyncedAt, recent.toIso8601String());
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ff_old_1',
            remoteId: const Value('old-1'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 500,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Older tx kept on incremental',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );

    String? capturedStart;
    when(
      () => remote.getTransactions(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
        start: any(named: 'start'),
        end: any(named: 'end'),
        type: any(named: 'type'),
      ),
    ).thenAnswer((inv) async {
      capturedStart = inv.namedArguments[#start] as String?;
      return _emptyPage();
    });

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    expect(capturedStart, isNotNull);
    expect(capturedStart, matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
    expect(await local.getTransactionByLocalId('ff_old_1'), isNotNull);
  });

  group('Firefly III 76ba4ff alignment', () {
    test('pulls all split lines keyed by transaction_journal_id and fetches reconciliation rows', () async {
      when(
        () => remote.getTransactions(
          page: 1,
          limit: 50,
          type: null,
        ),
      ).thenAnswer(
        (_) async => <String, dynamic>{
          'data': <Map<String, dynamic>>[
            <String, dynamic>{
              'id': '900',
              'attributes': <String, dynamic>{
                'created_at': '2026-12-20T10:00:00+05:30',
                'updated_at': '2026-12-20T10:00:00+05:30',
                'transactions': <Map<String, dynamic>>[
                  <String, dynamic>{
                    'transaction_journal_id': '9001',
                    'type': 'withdrawal',
                    'date': '2026-12-20T10:00:00+05:30',
                    'amount': '500.00',
                    'currency_code': 'NPR',
                    'currency_symbol': 'Rs.',
                    'currency_decimal_places': 2,
                    'description': 'Shared Dinner',
                    'category_name': 'Food',
                    'source_id': '1',
                    'source_name': 'Checking',
                  },
                  <String, dynamic>{
                    'transaction_journal_id': '9002',
                    'type': 'withdrawal',
                    'date': '2026-12-20T10:00:00+05:30',
                    'amount': '300.00',
                    'currency_code': 'NPR',
                    'currency_symbol': 'Rs.',
                    'currency_decimal_places': 2,
                    'description': 'Shared Dinner',
                    'category_name': 'Social',
                    'source_id': '1',
                    'source_name': 'Checking',
                  },
                ],
              },
            },
          ],
          'meta': <String, dynamic>{
            'pagination': <String, dynamic>{'total_pages': 1},
          },
        },
      );

      when(
        () => remote.getTransactions(
          page: 1,
          limit: 50,
          type: TransactionTypes.reconciliation,
        ),
      ).thenAnswer(
        (_) async => <String, dynamic>{
          'data': <Map<String, dynamic>>[
            <String, dynamic>{
              'id': '901',
              'attributes': <String, dynamic>{
                'created_at': '2026-12-21T10:00:00+05:30',
                'updated_at': '2026-12-21T10:00:00+05:30',
                'transactions': <Map<String, dynamic>>[
                  <String, dynamic>{
                    'transaction_journal_id': '9011',
                    'type': 'reconciliation',
                    'date': '2026-12-21T10:00:00+05:30',
                    'amount': '10.00',
                    'currency_code': 'NPR',
                    'currency_symbol': 'Rs.',
                    'currency_decimal_places': 2,
                    'description': 'Cash reconciliation (NPR)',
                    'reconciled': true,
                  },
                ],
              },
            },
          ],
          'meta': <String, dynamic>{
            'pagination': <String, dynamic>{'total_pages': 1},
          },
        },
      );

      final result = await repo.runSync(full: true);
      expect(result.isRight(), isTrue);

      final s1 = await local.getTransactionByLocalId('ff_900_9001');
      final s2 = await local.getTransactionByLocalId('ff_900_9002');
      final rec = await local.getTransactionByLocalId('ff_901_9011');
      expect(s1, isNotNull);
      expect(s2, isNotNull);
      expect(s1!.amountMinor, 50000);
      expect(s2!.amountMinor, 30000);
      expect(s1.splitCount, 2);
      expect(s2.splitCount, 2);
      expect(rec, isNotNull);
      expect(rec!.type, TransactionTypes.reconciliation);
      expect(rec.reconciled, isTrue);
    });

    test('strips newlines from description and rejects transfer missing endpoint', () {
      final withdrawal = Transaction(
        localId: 'desc-1',
        type: TransactionTypes.withdrawal,
        date: now,
        amountMinor: 20000,
        currencyCode: 'NPR',
        currencySymbol: 'Rs.',
        currencyDecimalPlaces: 2,
        sourceName: 'Cash',
        destinationName: 'Fuel Station',
        description: 'Fuel\r\n(Sample note)',
        notes: 'Line 1\nLine 2',
        reconciled: false,
        isDeleted: false,
        splitCount: 1,
        syncState: SyncStates.pendingCreate,
        createdAt: now,
        updatedAt: now,
      );
      final body = SyncMappers.buildTransactionCreateBody(
        tx: withdrawal,
        externalId: 'desc-1',
      );
      final split = (body['transactions'] as List).first as Map<String, dynamic>;
      expect(split['description'], 'Fuel (Sample note)');
      expect(split['notes'], 'Line 1\nLine 2');

      final badTransfer = withdrawal.copyWith(
        type: TransactionTypes.transfer,
        sourceName: const Value('Checking'),
        destinationName: const Value(null),
      );
      expect(
        () => SyncMappers.buildTransactionCreateBody(
          tx: badTransfer,
          externalId: 'bad-trf',
        ),
        throwsA(isA<FormatException>()),
      );
    });
  });

  test('nextRetryAt exponential backoff filters pending queue items until due and resets on retry', () async {
    final base = DateTime.utc(2026, 12, 25, 10, 0, 0);
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-backoff',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'tx-b',
            operation: SyncStates.pendingCreate,
            payloadJson: '{}',
            createdAt: base,
            updatedAt: base,
          ),
        );

    await local.markQueuePendingFailure(
      'q-backoff',
      attempts: 2,
      error: 'timeout',
      now: base,
    );
    // attempts=2 => 5 * 2^(2-1) = 10s
    expect(await local.getPendingQueueItems(now: base.add(const Duration(seconds: 9))), isEmpty);
    expect((await local.getPendingQueueItems(now: base.add(const Duration(seconds: 10)))).length, 1);

    await local.resetQueueItemToPending('q-backoff');
    final reset = await local.getQueueItemById('q-backoff');
    expect(reset!.nextRetryAt, isNull);
    expect((await local.getPendingQueueItems(now: base)).length, 1);
  });

  test('resolveConflictAcceptServer overwrites local dirty tx on 200 and hard-deletes on 404', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'dirty-200',
            remoteId: const Value('200'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 1000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Local conflict',
            syncState: const Value(SyncStates.failed),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-c-200',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'dirty-200',
            operation: SyncStates.pendingUpdate,
            payloadJson: '{}',
            remoteId: const Value('200'),
            status: const Value(SyncQueueStatus.failed),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.getTransactionById('200')).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <String, dynamic>{
          'id': '200',
          'attributes': <String, dynamic>{
            'transactions': <Map<String, dynamic>>[
              <String, dynamic>{
                'transaction_journal_id': '900',
                'type': 'withdrawal',
                'date': now.toIso8601String(),
                'amount': '22.50',
                'currency_code': 'USD',
                'currency_symbol': r'$',
                'currency_decimal_places': 2,
                'description': 'Server wins',
              },
            ],
          },
        },
      },
    );

    final ok = await repo.resolveConflictAcceptServer('q-c-200');
    expect(ok.isRight(), isTrue);
    final updated = await local.getTransactionByLocalId('dirty-200');
    expect(updated, isNotNull);
    expect(updated!.description, 'Server wins');
    expect(updated.amountMinor, 2250);
    expect(updated.syncState, SyncStates.synced);
    expect((await local.getQueueItemById('q-c-200'))!.status, SyncQueueStatus.completed);

    // 404 case
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'dirty-404',
            remoteId: const Value('404'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 500,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Deleted on server',
            syncState: const Value(SyncStates.failed),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-c-404',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'dirty-404',
            operation: SyncStates.pendingUpdate,
            payloadJson: '{}',
            remoteId: const Value('404'),
            status: const Value(SyncQueueStatus.failed),
            createdAt: now,
            updatedAt: now,
          ),
        );
    when(() => remote.getTransactionById('404')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/transactions/404'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/transactions/404'),
          statusCode: 404,
        ),
        type: DioExceptionType.badResponse,
      ),
    );

    final deleted = await repo.resolveConflictAcceptServer('q-c-404');
    expect(deleted.isRight(), isTrue);
    expect(await local.getTransactionByLocalId('dirty-404'), isNull);
    expect((await local.getQueueItemById('q-c-404'))!.status, SyncQueueStatus.completed);
  });

  test('buildSplitSafeTransactionUpdateBody preserves sibling splits and refuses mismatch', () {
    final existingGroup = <String, dynamic>{
      'data': <String, dynamic>{
        'id': '700',
        'attributes': <String, dynamic>{
          'transactions': <Map<String, dynamic>>[
            <String, dynamic>{
              'transaction_journal_id': '7001',
              'type': 'withdrawal',
              'date': '2026-12-20T10:00:00+05:30',
              'amount': '5000.00',
              'description': 'Auto EMI #15 principal',
              'currency_code': 'NPR',
              'source_id': '10',
              'destination_id': '20',
              'category_name': 'Auto EMI',
              'tags': <String>['emi', 'auto-loan'],
            },
            <String, dynamic>{
              'transaction_journal_id': '7002',
              'type': 'withdrawal',
              'date': '2026-12-20T10:00:00+05:30',
              'amount': '2000.00',
              'description': 'Auto EMI #15 interest',
              'currency_code': 'NPR',
              'source_id': '10',
              'destination_id': '30',
              'category_name': 'Loan Interest',
              'tags': <String>['emi', 'loan-interest', 'auto-loan'],
            },
          ],
        },
      },
    };
    final edited = Transaction(
      localId: 'ff_700_7001',
      remoteId: '700',
      transactionJournalId: '7001',
      type: TransactionTypes.withdrawal,
      date: now,
      amountMinor: 510000,
      currencyCode: 'NPR',
      currencySymbol: 'Rs.',
      currencyDecimalPlaces: 2,
      sourceId: '10',
      destinationId: '20',
      categoryName: 'Auto EMI',
      description: 'Auto EMI #15\nprincipal',
      reconciled: false,
      isDeleted: false,
      splitCount: 2,
      syncState: SyncStates.pendingUpdate,
      createdAt: now,
      updatedAt: now,
    );

    final body = SyncMappers.buildSplitSafeTransactionUpdateBody(
      existingGroupJson: existingGroup,
      tx: edited,
      transactionJournalId: '7001',
      externalId: 'ff_700_7001',
    );
    final splits = body['transactions'] as List<Map<String, dynamic>>;
    expect(splits.length, 2);
    expect(splits[0]['transaction_journal_id'], '7001');
    expect(splits[0]['amount'], '5100.00');
    expect(splits[0]['description'], 'Auto EMI #15 principal');
    expect(splits[1]['transaction_journal_id'], '7002');
    expect(splits[1]['amount'], '2000.00');
    expect(splits[1]['category_name'], 'Loan Interest');

    expect(
      () => SyncMappers.buildSplitSafeTransactionUpdateBody(
        existingGroupJson: existingGroup,
        tx: edited,
        transactionJournalId: '9999',
        externalId: 'nope',
      ),
      throwsA(isA<FormatException>()),
    );
  });

  test('mapPiggyBank parses v6.7.8 accounts array and money fields', () {
    final mapped = SyncMappers.mapPiggyBank(
      <String, dynamic>{
        'id': '7',
        'attributes': <String, dynamic>{
          'name': 'Emergency Fund',
          'active': true,
          'order': 2,
          'percentage': 40,
          'notes': 'Keep 6 months',
          'currency_code': 'NPR',
          'currency_symbol': 'Rs.',
          'currency_decimal_places': 2,
          'target_amount': '100000.00',
          'current_amount': '40000.50',
          'left_to_save': '59999.50',
          'updated_at': '2026-12-25T10:00:00+00:00',
          'accounts': <Map<String, dynamic>>[
            <String, dynamic>{
              'account_id': '12',
              'name': 'Savings Vault',
              'current_amount': '40000.50',
            },
          ],
        },
      },
      now,
    );

    expect(mapped, isNotNull);
    expect(mapped!.id.value, '7');
    expect(mapped.name.value, 'Emergency Fund');
    expect(mapped.accountId.value, '12');
    expect(mapped.accountName.value, 'Savings Vault');
    expect(mapped.currencyCode.value, 'NPR');
    expect(mapped.currencySymbol.value, 'Rs.');
    expect(mapped.currencyDecimalPlaces.value, 2);
    expect(mapped.targetAmountMinor.value, 10000000);
    expect(mapped.currentAmountMinor.value, 4000050);
    expect(mapped.leftToSaveMinor.value, 5999950);
    expect(mapped.percentage.value, 40);
    expect(mapped.active.value, isTrue);
    expect(mapped.order.value, 2);
    expect(mapped.notes.value, 'Keep 6 months');
    expect(mapped.syncedAt.value, now);

    expect(SyncMappers.mapPiggyBank(<String, dynamic>{'id': '8', 'attributes': <String, dynamic>{}}, now), isNull);
  });

  test('multi-split pending_create posts once, hydrates rule fields, and marks all rows synced', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'sp-1',
            externalId: const Value('sp-1'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 500000,
            currencyCode: 'NPR',
            currencySymbol: 'Rs.',
            sourceId: const Value('10'),
            destinationName: const Value('Bank'),
            description: 'EMI line 1',
            splitCount: const Value(2),
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'sp-2',
            externalId: const Value('sp-2'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 200000,
            currencyCode: 'NPR',
            currencySymbol: 'Rs.',
            sourceId: const Value('10'),
            destinationName: const Value('Bank'),
            description: 'EMI line 2',
            splitCount: const Value(2),
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-split-1',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'sp-1',
            operation: SyncStates.pendingCreate,
            externalId: const Value('sp-1'),
            payloadJson: '''
{
  "error_if_duplicate_hash": true,
  "apply_rules": false,
  "fire_webhooks": true,
  "transactions": [
    {"type":"withdrawal","amount":"5000.00","external_id":"sp-1","description":"EMI line 1"},
    {"type":"withdrawal","amount":"2000.00","external_id":"sp-2","description":"EMI line 2"}
  ]
}''',
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.searchTransactionsByExternalId('sp-1')).thenAnswer((_) async => _emptyPage());
    Map<String, dynamic>? capturedBody;
    when(() => remote.createTransaction(any())).thenAnswer((invocation) async {
      capturedBody = invocation.positionalArguments.first as Map<String, dynamic>;
      return <String, dynamic>{
        'data': <String, dynamic>{
          'id': '880',
          'attributes': <String, dynamic>{
            'transactions': <Map<String, dynamic>>[
              <String, dynamic>{
                'transaction_journal_id': '8801',
                'external_id': 'sp-1',
                'budget_id': 'b1',
                'budget_name': 'Transport',
                'category_id': 'c1',
                'category_name': 'Auto EMI',
                'tags': <String>['emi', 'auto'],
                'reconciled': true,
                'description': 'EMI principal (rule)',
                'notes': 'Rule note 1',
              },
              <String, dynamic>{
                'transaction_journal_id': '8802',
                'external_id': 'sp-2',
                'budget_id': 'b2',
                'budget_name': 'Fees',
                'category_id': 'c2',
                'category_name': 'Loan Interest',
                'tags': <String>['interest'],
                'reconciled': false,
                'description': 'EMI interest (rule)',
                'notes': 'Rule note 2',
              },
            ],
          },
        },
      };
    });

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);
    verify(() => remote.searchTransactionsByExternalId('sp-1')).called(1);
    verify(() => remote.createTransaction(any())).called(1);

    expect(capturedBody!['error_if_duplicate_hash'], isFalse);
    expect(capturedBody!['apply_rules'], isTrue);
    expect(capturedBody!['fire_webhooks'], isFalse);
    expect((capturedBody!['transactions'] as List<dynamic>).length, 2);

    final row1 = await local.getTransactionByLocalId('sp-1');
    expect(row1!.syncState, SyncStates.synced);
    expect(row1.remoteId, '880');
    expect(row1.transactionJournalId, '8801');
    expect(row1.budgetId, 'b1');
    expect(row1.budgetName, 'Transport');
    expect(row1.categoryId, 'c1');
    expect(row1.categoryName, 'Auto EMI');
    expect(row1.tagsJson, '["emi","auto"]');
    expect(row1.reconciled, isTrue);
    expect(row1.description, 'EMI principal (rule)');
    expect(row1.notes, 'Rule note 1');

    final row2 = await local.getTransactionByLocalId('sp-2');
    expect(row2!.syncState, SyncStates.synced);
    expect(row2.remoteId, '880');
    expect(row2.transactionJournalId, '8802');
    expect(row2.budgetId, 'b2');
    expect(row2.budgetName, 'Fees');
    expect(row2.categoryId, 'c2');
    expect(row2.categoryName, 'Loan Interest');
    expect(row2.tagsJson, '["interest"]');
    expect(row2.reconciled, isFalse);
    expect(row2.description, 'EMI interest (rule)');
    expect(row2.notes, 'Rule note 2');

    final q = await local.getQueueItemById('q-split-1');
    expect(q!.status, SyncQueueStatus.completed);
    expect(q.remoteId, '880');
    expect(q.transactionJournalId, '8801');
  });

  test('pull overwrites server-side type change in place without touching dirty local rows', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'local-clean-tx',
            remoteId: const Value('300'),
            transactionJournalId: const Value('3001'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 15000,
            currencyCode: 'NPR',
            currencySymbol: 'Rs.',
            description: 'Old withdrawal',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'local-dirty-tx',
            remoteId: const Value('301'),
            transactionJournalId: const Value('3011'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 25000,
            currencyCode: 'NPR',
            currencySymbol: 'Rs.',
            description: 'Pending local edit',
            syncState: const Value(SyncStates.pendingUpdate),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(
      () => remote.getTransactions(
        page: 1,
        limit: 50,
        start: null,
        end: null,
        type: TransactionTypes.reconciliation,
      ),
    ).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': '300',
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': '3001',
                  'type': TransactionTypes.reconciliation,
                  'date': now.toIso8601String(),
                  'amount': '150.00',
                  'currency_code': 'NPR',
                  'currency_symbol': 'Rs.',
                  'currency_decimal_places': 2,
                  'description': 'Server reconciled',
                },
              ],
            },
          },
          <String, dynamic>{
            'id': '301',
            'attributes': <String, dynamic>{
              'transactions': <Map<String, dynamic>>[
                <String, dynamic>{
                  'transaction_journal_id': '3011',
                  'type': TransactionTypes.reconciliation,
                  'date': now.toIso8601String(),
                  'amount': '999.00',
                  'currency_code': 'NPR',
                  'currency_symbol': 'Rs.',
                  'currency_decimal_places': 2,
                  'description': 'Should not overwrite dirty row',
                },
              ],
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );

    final result = await repo.runSync(full: true);
    expect(result.isRight(), isTrue);

    final clean = await local.getTransactionByLocalId('local-clean-tx');
    expect(clean, isNotNull);
    expect(clean!.type, TransactionTypes.reconciliation);
    expect(clean.description, 'Server reconciled');
    expect(clean.transactionJournalId, '3001');
    expect(clean.syncState, SyncStates.synced);

    final dirty = await local.getTransactionByLocalId('local-dirty-tx');
    expect(dirty, isNotNull);
    expect(dirty!.type, TransactionTypes.withdrawal);
    expect(dirty.description, 'Pending local edit');
    expect(dirty.amountMinor, 25000);
    expect(dirty.syncState, SyncStates.pendingUpdate);
  });

  test('normal sync pulls tags into Tags table and prunes removed tags', () async {
    final now = DateTime.utc(2026, 12, 27);
    await db.into(db.tags).insert(
          TagsCompanion.insert(
            id: 'stale-tag',
            tag: 'old-tag',
            syncedAt: Value(now),
          ),
        );

    when(
      () => remote.getTags(
        page: any(named: 'page'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': '10',
            'attributes': <String, dynamic>{
              'tag': 'groceries',
              'description': 'Food shopping',
              'date': '2026-12-01',
              'updated_at': '2026-12-27T00:00:00+00:00',
            },
          },
          <String, dynamic>{
            'id': '11',
            'attributes': <String, dynamic>{
              'tag': 'travel',
              'updated_at': '2026-12-27T00:00:00+00:00',
            },
          },
        ],
        'meta': <String, dynamic>{
          'pagination': <String, dynamic>{'total_pages': 1},
        },
      },
    );

    final result = await repo.runSync();
    expect(result.isRight(), isTrue);

    final tags = await db.select(db.tags).get();
    expect(tags.map((t) => t.tag).toList()..sort(), <String>['groceries', 'travel']);
  });

  test('reconciled update omits all forbidden keys and split-safe update preserves siblings and group_title', () {
    final reconciledTx = Transaction(
      localId: 'rec-tx',
      remoteId: '77',
      transactionJournalId: '7701',
      type: TransactionTypes.transfer,
      date: now,
      amountMinor: 5000,
      currencyCode: 'USD',
      currencySymbol: r'$',
      currencyDecimalPlaces: 2,
      foreignAmountMinor: 650000,
      foreignCurrencyCode: 'NPR',
      foreignCurrencyDecimalPlaces: 2,
      sourceId: '1',
      sourceName: 'Bank A',
      destinationId: '2',
      destinationName: 'Bank B',
      description: 'D' * 1200,
      notes: 'Note ok',
      reconciled: true,
      isDeleted: false,
      splitCount: 1,
      syncState: SyncStates.pendingUpdate,
      createdAt: now,
      updatedAt: now,
    );
    final updateBody = SyncMappers.buildTransactionUpdateBody(
      tx: reconciledTx,
      transactionJournalId: '7701',
      externalId: 'ext-rec',
    );
    final updateSplit = (updateBody['transactions'] as List).single as Map<String, dynamic>;
    for (final forbidden in const <String>[
      'amount',
      'currency_code',
      'currency_id',
      'foreign_amount',
      'foreign_currency_code',
      'foreign_currency_id',
      'source_id',
      'source_name',
      'destination_id',
      'destination_name',
    ]) {
      expect(updateSplit.containsKey(forbidden), isFalse, reason: 'must omit $forbidden');
    }
    expect((updateSplit['description'] as String).length, FireflyTextUtils.maxDescriptionLength);

    final group = <String, dynamic>{
      'data': <String, dynamic>{
        'id': '77',
        'attributes': <String, dynamic>{
          'group_title': 'Trip Receipt',
          'transactions': <Map<String, dynamic>>[
            <String, dynamic>{
              'transaction_journal_id': '7701',
              'type': 'transfer',
              'date': '2026-12-20T10:00:00+00:00',
              'amount': '50.00',
              'description': 'Edited leg',
              'reconciled': true,
            },
            <String, dynamic>{
              'transaction_journal_id': '7702',
              'type': 'withdrawal',
              'date': '2026-12-20T10:00:00+00:00',
              'amount': '20.00',
              'currency_code': 'USD',
              'foreign_amount': '2500.00',
              'foreign_currency_code': 'NPR',
              'source_name': 'Cash Wallet',
              'destination_id': '30',
              'category_id': 'c9',
              'category_name': 'Dining',
              'budget_id': 'b1',
              'bill_id': 'bill-7',
              'order': 2,
              'piggy_bank_id': 'p1',
              'piggy_bank_name': 'Holiday',
              'notes': 'Keep me',
              'tags': <String>['trip', 'trip'],
              'external_id': 'ext-sib',
              'reconciled': false,
            },
            <String, dynamic>{
              'transaction_journal_id': '7703',
              'type': 'withdrawal',
              'date': '2026-12-20T10:00:00+00:00',
              'amount': '10.00',
              'currency_code': 'USD',
              'foreign_amount': '1200.00',
              'foreign_currency_code': 'NPR',
              'source_id': '10',
              'destination_name': 'Locked Merchant',
              'description': 'Locked sibling',
              'reconciled': true,
            },
          ],
        },
      },
    };
    final splitBody = SyncMappers.buildSplitSafeTransactionUpdateBody(
      existingGroupJson: group,
      tx: reconciledTx,
      transactionJournalId: '7701',
      externalId: 'ext-rec',
    );
    expect(splitBody['group_title'], 'Trip Receipt');
    final splits = splitBody['transactions'] as List<Map<String, dynamic>>;
    final sib = splits[1];
    expect(sib['foreign_amount'], '2500.00');
    expect(sib['foreign_currency_code'], 'NPR');
    expect(sib['source_name'], 'Cash Wallet');
    expect(sib['destination_id'], '30');
    expect(sib['category_id'], 'c9');
    expect(sib['bill_id'], 'bill-7');
    expect(sib['order'], 2);
    expect(sib['piggy_bank_id'], 'p1');
    expect(sib['piggy_bank_name'], 'Holiday');
    expect(sib['notes'], 'Keep me');
    expect(sib['tags'], <String>['trip']);
    expect(sib['external_id'], 'ext-sib');
    final lockedSib = splits[2];
    expect(lockedSib.containsKey('amount'), isFalse);
    expect(lockedSib.containsKey('foreign_amount'), isFalse);
    expect(lockedSib.containsKey('source_id'), isFalse);
    expect(lockedSib.containsKey('destination_name'), isFalse);
  });

  test('multi-split update push strips reconciled forbidden keys and sets group_title', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'ms-1',
            externalId: const Value('ms-1'),
            remoteId: const Value('555'),
            transactionJournalId: const Value('5551'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 1000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Split A',
            splitCount: const Value(2),
            syncState: const Value(SyncStates.pendingUpdate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-ms-upd',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'ms-1',
            operation: SyncStates.pendingUpdate,
            remoteId: const Value('555'),
            payloadJson: '''
{
  "_amberfly_split_edit": true,
  "transactions": [
    {"transaction_journal_id":"5551","external_id":"ms-1","type":"withdrawal","amount":"10.00","source_id":"1","description":"Split A","reconciled":true},
    {"transaction_journal_id":"5552","external_id":"ms-2","type":"reconciliation","amount":"5.00","source_name":"Auto Rec","destination_id":"1","description":"Split B","reconciled":false}
  ]
}''',
            createdAt: now,
            updatedAt: now,
          ),
        );

    Map<String, dynamic>? captured;
    when(() => remote.updateTransaction('555', any())).thenAnswer((inv) async {
      captured = inv.positionalArguments[1] as Map<String, dynamic>;
      return <String, dynamic>{
        'data': <String, dynamic>{
          'id': '555',
          'attributes': <String, dynamic>{
            'transactions': <Map<String, dynamic>>[
              <String, dynamic>{'transaction_journal_id': '5551', 'external_id': 'ms-1'},
              <String, dynamic>{'transaction_journal_id': '5552', 'external_id': 'ms-2'},
            ],
          },
        },
      };
    });

    final res = await repo.runSync();
    expect(res.isRight(), isTrue);
    expect(captured!['group_title'], 'Split A');
    final splits = captured!['transactions'] as List<Map<String, dynamic>>;
    expect(splits[0].containsKey('amount'), isFalse);
    expect(splits[0].containsKey('source_id'), isFalse);
    expect(splits[1].containsKey('source_name'), isFalse);
  });

  test('attachment remaps localId/externalId on tx sync and enforces 0-byte and numeric attachable_id guards', () async {
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'tx-att',
            externalId: const Value('ext-att'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 1000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Receipt',
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-remap-local',
            attachableId: 'tx-att',
            filename: 'a.pdf',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-remap-ext',
            attachableId: 'ext-att',
            filename: 'b.pdf',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-tx-att',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'tx-att',
            operation: SyncStates.pendingCreate,
            payloadJson: '{}',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await local.completeTransactionSync(
      queueItemId: 'q-tx-att',
      localId: 'tx-att',
      remoteId: '91',
      transactionJournalId: '9101',
    );
    expect((await local.getAttachmentByLocalId('att-remap-local'))!.attachableId, '9101');
    expect((await local.getAttachmentByLocalId('att-remap-ext'))!.attachableId, '9101');

    // Split sync & split update remapping.
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'sp-att',
            externalId: const Value('ext-sp-att'),
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 500,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Split receipt',
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-sp-1',
            attachableId: 'sp-att',
            filename: 's1.pdf',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-sp-att',
            entityType: SyncEntityTypes.transaction,
            entityLocalId: 'sp-att',
            operation: SyncStates.pendingCreate,
            payloadJson: '{}',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await local.completeSplitTransactionSync(
      queueItemId: 'q-sp-att',
      remoteId: '92',
      byExternalId: const {
        'ext-sp-att': (transactionJournalId: '9201', hydratedFields: null),
      },
      primaryJournalId: '9201',
    );
    expect((await local.getAttachmentByLocalId('att-sp-1'))!.attachableId, '9201');

    // Attachment push guards: waiting for tx sync, then 0-byte rejection.
    final tempDir = await Directory.systemTemp.createTemp('amberfly_sync_att');
    addTearDown(() async {
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });
    final okFile = File('${tempDir.path}/ok.pdf')..writeAsBytesSync(<int>[1, 2, 3]);
    final emptyFile = File('${tempDir.path}/empty.pdf')..writeAsBytesSync(const <int>[]);

    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-wait',
            attachableId: 'unsynced-tx-id',
            filename: 'wait.pdf',
            localPath: Value(okFile.path),
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-att-wait',
            entityType: SyncEntityTypes.attachment,
            entityLocalId: 'att-wait',
            operation: SyncStates.pendingCreate,
            payloadJson: '{"filename":"wait.pdf"}',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-empty',
            attachableId: '9101',
            filename: 'empty.pdf',
            localPath: Value(emptyFile.path),
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-att-empty',
            entityType: SyncEntityTypes.attachment,
            entityLocalId: 'att-empty',
            operation: SyncStates.pendingCreate,
            payloadJson: '{"filename":"empty.pdf"}',
            createdAt: now,
            updatedAt: now,
          ),
        );

    final guardRes = await repo.runSync();
    expect(guardRes.isRight(), isTrue);
    final qWait = await local.getQueueItemById('q-att-wait');
    expect(qWait!.status, SyncQueueStatus.failed);
    expect(qWait.lastError, contains('waiting for its transaction'));
    final qEmpty = await local.getQueueItemById('q-att-empty');
    expect(qEmpty!.status, SyncQueueStatus.failed);
    expect(qEmpty.lastError, contains('empty'));
    verifyNever(() => remote.createAttachment(any()));
  });

  test('category pending_update pushes clamped body and handles 404 cleanly', () async {
    await db.into(db.categories).insert(
          CategoriesCompanion.insert(
            id: 'cat-42',
            name: 'Old',
            color: const Value('111111'),
            syncedAt: Value(now),
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-cat-upd',
            entityType: SyncEntityTypes.category,
            entityLocalId: 'cat-42',
            operation: SyncStates.pendingUpdate,
            remoteId: const Value('cat-42'),
            payloadJson: '{"name":"${'c' * 120}","color":"#aabbcc","notes":"${'n' * 10}"}',
            createdAt: now,
            updatedAt: now,
          ),
        );
    Map<String, dynamic>? captured;
    when(() => remote.updateCategory('cat-42', any())).thenAnswer((inv) async {
      captured = inv.positionalArguments[1] as Map<String, dynamic>;
      return <String, dynamic>{
        'data': <String, dynamic>{
          'id': 'cat-42',
          'attributes': <String, dynamic>{
            'name': 'c' * 100,
            'color': 'aabbcc',
            'notes': 'n' * 10,
          },
        },
      };
    });

    final ok = await repo.runSync();
    expect(ok.isRight(), isTrue);
    expect((captured!['name'] as String).length, 100);
    expect(captured!['color'], 'aabbcc');
    expect((await local.getQueueItemById('q-cat-upd'))!.status, SyncQueueStatus.completed);

    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-cat-404',
            entityType: SyncEntityTypes.category,
            entityLocalId: 'cat-404',
            operation: SyncStates.pendingUpdate,
            remoteId: const Value('cat-404'),
            payloadJson: '{"name":"Ghost"}',
            createdAt: now,
            updatedAt: now,
          ),
        );
    when(() => remote.updateCategory('cat-404', any())).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/categories/cat-404'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/categories/cat-404'),
          statusCode: 404,
        ),
        type: DioExceptionType.badResponse,
      ),
    );
    await repo.runSync();
    final q404 = await local.getQueueItemById('q-cat-404');
    expect(q404!.status, SyncQueueStatus.failed);
    expect(q404.lastStatusCode, 404);
  });

  test('mapQueueRow extracts summary from first split description then group_title', () {
    SyncQueueData row(String payload) => SyncQueueData(
          id: 'q1',
          entityType: SyncEntityTypes.transaction,
          entityLocalId: 'tx1',
          operation: SyncStates.pendingCreate,
          payloadJson: payload,
          status: SyncQueueStatus.pending,
          attempts: 0,
          createdAt: now,
          updatedAt: now,
        );
    expect(
      SyncMappers.mapQueueRow(
        row('{"group_title":"Group","transactions":[{"description":"First Line"}]}'),
      ).summary,
      'First Line',
    );
    expect(
      SyncMappers.mapQueueRow(
        row('{"group_title":"Group Only","transactions":[{}]}'),
      ).summary,
      'Group Only',
    );
  });
}
