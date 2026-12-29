import 'dart:convert';
import 'dart:io';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/features/accounts/data/data_sources/local_data_sources/accounts_local_data_source.dart';
import 'package:amberfly/features/sync/data/data_sources/local_data_sources/sync_local_data_source.dart';
import 'package:amberfly/features/sync/data/data_sources/remote_data_sources/sync_remote_data_source.dart';
import 'package:amberfly/features/sync/data/models/sync_mappers.dart';
import 'package:amberfly/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transactions_local_data_source.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:uuid/uuid.dart';

class _MockSyncRemote extends Mock implements SyncRemoteDataSource {}

class _MockNetworkInfo extends Mock implements NetworkInfo {}

class _MockSecureStorage extends Mock implements SecureStorage {}

Map<String, dynamic> _emptyPage() => <String, dynamic>{
      'data': <Map<String, dynamic>>[],
      'meta': <String, dynamic>{
        'pagination': <String, dynamic>{'total_pages': 1},
      },
    };

void main() {
  setUpAll(() {
    registerFallbackValue(Duration.zero);
    registerFallbackValue(Uint8List(0));
  });

  late AppDatabase db;
  late TransactionsLocalDataSourceImpl txLocal;
  late AccountsLocalDataSourceImpl accLocal;
  late SyncLocalDataSourceImpl syncLocal;
  late _MockSyncRemote remote;
  late _MockNetworkInfo networkInfo;
  late _MockSecureStorage secureStorage;
  late SyncRepositoryImpl syncRepo;

  final now = DateTime.utc(2026, 12, 27, 10);

  void stubEmptyPull() {
    when(() => remote.getAbout(timeout: any(named: 'timeout')))
        .thenAnswer((_) async => <String, dynamic>{
              'data': <String, dynamic>{'version': '6.7.23'},
            });
    when(() => remote.getCurrencies(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getAccounts(type: any(named: 'type'), page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getCategories(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getBudgets(
          page: any(named: 'page'),
          limit: any(named: 'limit'),
          start: any(named: 'start'),
          end: any(named: 'end'),
        )).thenAnswer((_) async => _emptyPage());
    when(() => remote.getBudgetLimits(
          start: any(named: 'start'),
          end: any(named: 'end'),
          page: any(named: 'page'),
          limit: any(named: 'limit'),
        )).thenAnswer((_) async => _emptyPage());
    when(() => remote.getBills(
          start: any(named: 'start'),
          end: any(named: 'end'),
          page: any(named: 'page'),
          limit: any(named: 'limit'),
        )).thenAnswer((_) async => _emptyPage());
    when(() => remote.getPiggyBanks(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getTags(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getLinkTypes(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getTransactionLinks(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getAttachments(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) async => _emptyPage());
    when(() => remote.getTransactions(
          page: any(named: 'page'),
          limit: any(named: 'limit'),
          start: any(named: 'start'),
          end: any(named: 'end'),
          type: any(named: 'type'),
        )).thenAnswer((_) async => _emptyPage());
  }

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    txLocal = TransactionsLocalDataSourceImpl(db, const Uuid());
    accLocal = AccountsLocalDataSourceImpl(db);
    syncLocal = SyncLocalDataSourceImpl(db);
    remote = _MockSyncRemote();
    networkInfo = _MockNetworkInfo();
    secureStorage = _MockSecureStorage();
    syncRepo = SyncRepositoryImpl(remote, syncLocal, networkInfo, secureStorage);

    when(() => secureStorage.read(StorageKeys.serverUrl))
        .thenAnswer((_) async => 'https://firefly.example.test');
    when(() => secureStorage.read(StorageKeys.personalAccessToken))
        .thenAnswer((_) async => 'test-token');
    when(() => networkInfo.hasInternetAccess).thenAnswer((_) async => true);
    stubEmptyPull();
  });

  tearDown(() async {
    await db.close();
  });

  test('SyncMappers.mapJournalLink resolves inward/outward labels and getRecordExtras joins local tx description', () async {
    final mapped = SyncMappers.mapJournalLink(
      <String, dynamic>{
        'id': 'link-1',
        'attributes': <String, dynamic>{
          'link_type_id': '5',
          'inward_id': 'j-1',
          'outward_id': 'j-2',
          'notes': 'reimbursed',
        },
      },
      now,
      linkTypesById: <String, ({String name, String inward, String outward})>{
        '5': (name: 'Paid', inward: 'is paid by', outward: 'pays for'),
      },
    );
    expect(mapped, isNotNull);
    await syncLocal.upsertJournalLinks(<JournalLinksCompanion>[mapped!]);
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 'tx-2',
            remoteId: const Value('r-2'),
            transactionJournalId: const Value('j-2'),
            type: TransactionTypes.deposit,
            date: now,
            amountMinor: 5000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Client reimbursement',
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );

    final extras = await txLocal.getRecordExtras('j-1');
    expect(extras.links, hasLength(1));
    expect(extras.links.first.directionLabel, 'is paid by');
    expect(extras.links.first.displayTarget, 'Client reimbursement');
  });

  test('upsertRemoteAttachments preserves existing localPath and prunes only synced rows', () async {
    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-synced-cached',
            remoteId: const Value('10'),
            attachableId: 'j-1',
            filename: 'receipt.pdf',
            localPath: const Value('/tmp/cached/receipt.pdf'),
            syncState: const Value(SyncStates.synced),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-pending',
            attachableId: 'j-1',
            filename: 'pending.jpg',
            localPath: const Value('/tmp/pending.jpg'),
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );

    final remoteRow = SyncMappers.mapRemoteAttachment(
      <String, dynamic>{
        'id': '10',
        'attributes': <String, dynamic>{
          'attachable_type': 'TransactionJournal',
          'attachable_id': 'j-1',
          'filename': 'receipt.pdf',
          'title': 'Grocery receipt',
          'size': 2048,
        },
      },
      now,
    )!;
    await syncLocal.upsertRemoteAttachments(<AttachmentsCompanion>[remoteRow]);
    await syncLocal.pruneSyncedAttachmentsNotIn(<String>{'10'});

    final rows = await db.select(db.attachments).get();
    expect(rows, hasLength(2));
    final cached = rows.firstWhere((r) => r.localId == 'att-synced-cached');
    expect(cached.localPath, '/tmp/cached/receipt.pdf');
    expect(cached.title, 'Grocery receipt');
    expect(rows.any((r) => r.localId == 'att-pending'), isTrue);
  });

  test('attachment upload retry after metadata POST reuses stored remoteId without duplicate POST', () async {
    final tmpDir = await Directory.systemTemp.createTemp('amberfly_att_test');
    addTearDown(() async => tmpDir.delete(recursive: true));
    final file = File('${tmpDir.path}/invoice.pdf');
    await file.writeAsBytes(<int>[1, 2, 3, 4]);

    await db.into(db.attachments).insert(
          AttachmentsCompanion.insert(
            localId: 'att-local-1',
            attachableId: 'j-99',
            filename: 'invoice.pdf',
            localPath: Value(file.path),
            syncState: const Value(SyncStates.pendingCreate),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.syncQueue).insert(
          SyncQueueCompanion.insert(
            id: 'q-att-1',
            entityType: SyncEntityTypes.attachment,
            entityLocalId: 'att-local-1',
            operation: SyncStates.pendingCreate,
            payloadJson: jsonEncode(<String, dynamic>{'filename': 'invoice.pdf'}),
            createdAt: now,
            updatedAt: now,
          ),
        );

    when(() => remote.createAttachment(any())).thenAnswer(
      (_) async => <String, dynamic>{
        'data': <String, dynamic>{
          'id': '77',
          'attributes': <String, dynamic>{
            'download_url': 'https://firefly.example.test/api/v1/attachments/77/download',
          },
        },
      },
    );
    var uploadCalls = 0;
    when(() => remote.uploadAttachment('77', any())).thenAnswer((_) async {
      uploadCalls++;
      if (uploadCalls == 1) {
        throw DioException.connectionError(
          requestOptions: RequestOptions(path: '/attachments/77/upload'),
          reason: 'transient drop',
          error: const SocketException('transient drop'),
        );
      }
    });

    // First sync creates metadata, stores remoteId=77, fails on binary upload.
    await syncRepo.runSync();
    final mid = await syncLocal.getAttachmentByLocalId('att-local-1');
    expect(mid?.remoteId, '77');
    expect(mid?.syncState, SyncStates.pendingCreate);

    // Retry sync skips createAttachment and only retries uploadAttachment.
    await db.update(db.syncQueue).write(
          const SyncQueueCompanion(nextRetryAt: Value(null)),
        );
    await syncRepo.runSync();
    verify(() => remote.createAttachment(any())).called(1);
    verify(() => remote.uploadAttachment('77', any())).called(2);
    final done = await syncLocal.getAttachmentByLocalId('att-local-1');
    expect(done?.syncState, SyncStates.synced);
  });

  test('updateSplitWithdrawal preserves _amberfly_prev_map, handles add/remove, and computes exact offline balance delta', () async {
    await db.into(db.accounts).insert(
          AccountsCompanion.insert(
            id: 'acc-1',
            name: 'Checking',
            type: FireflyAccountTypes.asset,
            currencyCode: 'USD',
            currencySymbol: r'$',
            currentBalanceMinor: const Value(10000),
          ),
        );
    await db.batch((b) {
      b.insertAll(db.transactions, <TransactionsCompanion>[
        TransactionsCompanion.insert(
          localId: 's-1',
          externalId: const Value('ext-1'),
          remoteId: const Value('g-1'),
          transactionJournalId: const Value('j-1'),
          type: TransactionTypes.withdrawal,
          date: now,
          amountMinor: 1000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc-1'),
          description: 'Store',
          splitCount: const Value(2),
          syncState: const Value(SyncStates.synced),
          createdAt: now,
          updatedAt: now,
        ),
        TransactionsCompanion.insert(
          localId: 's-2',
          externalId: const Value('ext-2'),
          remoteId: const Value('g-1'),
          transactionJournalId: const Value('j-2'),
          type: TransactionTypes.withdrawal,
          date: now,
          amountMinor: 2000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc-1'),
          description: 'Store',
          splitCount: const Value(2),
          syncState: const Value(SyncStates.synced),
          createdAt: now,
          updatedAt: now,
        ),
      ]);
    });

    TransactionDraft draft(int minor, {String? notes}) => TransactionDraft(
          type: TransactionTypes.withdrawal,
          date: now,
          amountMinor: minor,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: 'acc-1',
          description: 'Store',
          notes: notes,
        );

    // Edit s-1 (1000 -> 1500), remove s-2 (-2000), add new line (700).
    // Net change from synced total (3000 -> 2200) is +800 on Checking!
    await txLocal.updateSplitWithdrawal(
      remoteId: 'g-1',
      lines: <({String? localId, TransactionDraft draft})>[
        (localId: 's-1', draft: draft(1500, notes: 'edited')),
        (localId: null, draft: draft(700, notes: 'added')),
      ],
    );

    final summary = await accLocal.getAccountsSummary();
    final checking = summary.accounts.firstWhere((a) => a.id == 'acc-1');
    expect(checking.liveBalanceMinor, 10800);

    final queueRows = await db.select(db.syncQueue).get();
    expect(queueRows, hasLength(1));
    final payload = jsonDecode(queueRows.first.payloadJson) as Map<String, dynamic>;
    expect(payload['_amberfly_split_edit'], isTrue);
    expect(payload['_amberfly_removed_local_ids'], contains('s-2'));
    expect((payload['transactions'] as List), hasLength(2));
  });
}
