import 'dart:convert';
import 'dart:io';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transaction_local_mappers.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transactions_local_data_source.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late TransactionsLocalDataSourceImpl local;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    local = TransactionsLocalDataSourceImpl(db, const Uuid());
  });

  tearDown(() async {
    await db.close();
  });

  TransactionDraft makeDraft({
    String type = TransactionTypes.withdrawal,
    int amountMinor = 1000,
    String? sourceId = 'acc-1',
    String? destinationId,
    String description = 'Coffee',
    List<String> tags = const <String>[],
    bool reconciled = false,
  }) =>
      TransactionDraft(
        type: type,
        date: DateTime(2026, 12, 20, 10, 0),
        amountMinor: amountMinor,
        currencyCode: 'USD',
        currencySymbol: r'$',
        sourceId: sourceId,
        destinationId: destinationId,
        description: description,
        tags: tags,
        reconciled: reconciled,
      );

  group('TransactionsLocalDataSourceImpl _amberfly_prev snapshot', () {
    test('stores _amberfly_prev on first pending_update and preserves it across repeated offline edits',
        () async {
      final now = DateTime(2026, 12, 20, 10, 0);
      await db.into(db.transactions).insert(
            TransactionsCompanion.insert(
              localId: 'tx-synced',
              externalId: const Value('ext-1'),
              remoteId: const Value('remote-42'),
              transactionJournalId: const Value('journal-42'),
              type: TransactionTypes.withdrawal,
              date: now,
              amountMinor: 2500,
              currencyCode: 'USD',
              currencySymbol: r'$',
              sourceId: const Value('acc-1'),
              destinationId: const Value('exp-1'),
              description: 'Original',
              syncState: const Value(SyncStates.synced),
              createdAt: now,
              updatedAt: now,
            ),
          );

      // First offline edit: amount + source changed.
      await local.updateTransaction(
        localId: 'tx-synced',
        draft: makeDraft(
          type: TransactionTypes.withdrawal,
          amountMinor: 4000,
          sourceId: 'acc-2',
          destinationId: 'exp-1',
          description: 'Edit 1',
        ),
      );

      final firstQueue = await (db.select(db.syncQueue)
            ..where((q) => q.entityLocalId.equals('tx-synced')))
          .getSingle();
      final firstPayload =
          jsonDecode(firstQueue.payloadJson) as Map<String, dynamic>;
      expect(firstPayload['_amberfly_prev'], <String, dynamic>{
        'type': TransactionTypes.withdrawal,
        'amount_minor': 2500,
        'source_id': 'acc-1',
        'destination_id': 'exp-1',
      });

      // Second offline edit: type switched to transfer, amount changed again.
      await local.updateTransaction(
        localId: 'tx-synced',
        draft: makeDraft(
          type: TransactionTypes.transfer,
          amountMinor: 9999,
          sourceId: 'acc-2',
          destinationId: 'acc-3',
          description: 'Edit 2',
        ),
      );

      final secondQueue = await (db.select(db.syncQueue)
            ..where((q) => q.entityLocalId.equals('tx-synced')))
          .getSingle();
      expect(secondQueue.id, firstQueue.id);
      final secondPayload =
          jsonDecode(secondQueue.payloadJson) as Map<String, dynamic>;
      expect(secondPayload['_amberfly_prev'], <String, dynamic>{
        'type': TransactionTypes.withdrawal,
        'amount_minor': 2500,
        'source_id': 'acc-1',
        'destination_id': 'exp-1',
      });
    });

    test('does not set _amberfly_prev on pending_create updates', () async {
      final created = await local.createTransaction(
        makeDraft(amountMinor: 1500, sourceId: 'acc-1', description: 'Draft'),
      );

      await local.updateTransaction(
        localId: created.localId,
        draft: makeDraft(
          amountMinor: 3000,
          sourceId: 'acc-2',
          description: 'Updated draft',
        ),
      );

      final queueRow = await (db.select(db.syncQueue)
            ..where((q) => q.entityLocalId.equals(created.localId)))
          .getSingle();
      expect(queueRow.operation, SyncStates.pendingCreate);
      final payload = jsonDecode(queueRow.payloadJson) as Map<String, dynamic>;
      expect(payload.containsKey('_amberfly_prev'), isFalse);
    });
  });

  group('buildFilteredTransactionsQuery tags search', () {
    test('matches transaction tagsJson case-insensitively', () async {
      await local.createTransaction(
        makeDraft(
          description: 'Flight ticket',
          tags: const <String>['Vacation', 'Nepal'],
        ),
      );
      await local.createTransaction(
        makeDraft(
          description: 'Lunch',
          tags: const <String>['work'],
        ),
      );

      final matches = await local.getTransactions(
        filter: const TransactionFilter(query: 'vacat'),
      );
      expect(matches, hasLength(1));
      expect(matches.single.description, 'Flight ticket');
      expect(matches.single.tags, const <String>['Vacation', 'Nepal']);
    });
  });

  group('TransactionsLocalDataSourceImpl createSplitWithdrawal', () {
    test('writes N local rows with distinct UUIDs and one multi-split sync_queue row',
        () async {
      final created = await local.createSplitWithdrawal(<TransactionDraft>[
        makeDraft(
          amountMinor: 1200,
          description: 'Supermarket',
        ),
        makeDraft(
          amountMinor: 800,
          description: 'Supermarket',
        ),
      ]);

      expect(created, hasLength(2));
      expect(created[0].localId, isNot(equals(created[1].localId)));
      expect(created[0].externalId, created[0].localId);
      expect(created[1].externalId, created[1].localId);
      expect(created[0].splitCount, 2);
      expect(created[1].splitCount, 2);

      final txRows = await db.select(db.transactions).get();
      expect(txRows, hasLength(2));

      final queueRows = await db.select(db.syncQueue).get();
      expect(queueRows, hasLength(1));
      final q = queueRows.single;
      expect(q.operation, SyncStates.pendingCreate);

      final payload = jsonDecode(q.payloadJson) as Map<String, dynamic>;
      expect(payload['group_title'], 'Supermarket');
      expect(payload['error_if_duplicate_hash'], isFalse);
      expect(payload['apply_rules'], isTrue);
      expect(payload['fire_webhooks'], isFalse);
      final splits = payload['transactions'] as List<dynamic>;
      expect(splits, hasLength(2));
      expect(
        (splits[0] as Map<String, dynamic>)['external_id'],
        created[0].localId,
      );
      expect(
        (splits[1] as Map<String, dynamic>)['external_id'],
        created[1].localId,
      );
    });

    test('updateSplitWithdrawal sets group_title for multi-split updates', () async {
      final created = await local.createSplitWithdrawal(<TransactionDraft>[
        makeDraft(amountMinor: 1200, description: '  '),
        makeDraft(amountMinor: 800, description: 'Line 2'),
      ]);
      await (db.update(db.transactions)
            ..where((t) => t.localId.isIn(created.map((e) => e.localId).toList())))
          .write(
        const TransactionsCompanion(
          remoteId: Value('900'),
          syncState: Value(SyncStates.synced),
        ),
      );
      await local.updateSplitWithdrawal(
        remoteId: '900',
        lines: <({String? localId, TransactionDraft draft})>[
          (localId: created[0].localId, draft: makeDraft(amountMinor: 1500, description: '')),
          (localId: created[1].localId, draft: makeDraft(amountMinor: 500, description: 'Part 2')),
        ],
      );
      final q = (await db.select(db.syncQueue).get()).single;
      final payload = jsonDecode(q.payloadJson) as Map<String, dynamic>;
      expect(payload['group_title'], 'Split transaction');
    });
  });

  group('transaction local mappers & attachment guards', () {
    test('buildFireflyTransactionPayload clamps text and includes foreign and piggy bank fields', () {
      final payload = buildFireflyTransactionPayload(
        externalId: 'e' * 300,
        draft: TransactionDraft(
          type: TransactionTypes.transfer,
          date: DateTime.utc(2026, 12, 20),
          amountMinor: 10000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          foreignAmountMinor: 1350000,
          foreignCurrencyCode: 'NPR',
          foreignCurrencyDecimalPlaces: 2,
          sourceId: '1',
          sourceName: 'ShouldBeIgnoredWithId',
          destinationName: 'S' * 300,
          piggyBankName: 'P' * 300,
          description: 'D' * 1200,
          notes: 'N' * 40000,
          tags: <String>['  a  ', 'a', 'b' * 300],
        ),
      );
      final split = (payload['transactions'] as List).single as Map<String, dynamic>;
      expect((split['external_id'] as String).length, FireflyTextUtils.maxShortNameLength);
      expect((split['description'] as String).length, FireflyTextUtils.maxDescriptionLength);
      expect((split['notes'] as String).length, FireflyTextUtils.maxNotesLength);
      expect(split['source_id'], '1');
      expect(split.containsKey('source_name'), isFalse);
      expect((split['destination_name'] as String).length, FireflyTextUtils.maxShortNameLength);
      expect(split['foreign_amount'], '13500.00');
      expect(split['foreign_currency_code'], 'NPR');
      expect((split['piggy_bank_name'] as String).length, FireflyTextUtils.maxShortNameLength);
      expect((split['tags'] as List<String>)[0], 'a');
      expect((split['tags'] as List<String>)[1].length, FireflyTextUtils.maxShortNameLength);
    });

    test('buildEditorDefaultsFromRows keeps asset/liability and excludes cash', () {
      Account acc(String id, String type) => Account(
            id: id,
            name: id,
            type: type,
            active: true,
            includeNetWorth: true,
            objectHasCurrencySetting: true,
            currencyCode: 'USD',
            currencyName: 'US Dollar',
            currencySymbol: r'$',
            currencyDecimalPlaces: 2,
            currentBalanceMinor: 0,
            openingBalanceMinor: 0,
            virtualBalanceMinor: 0,
          );
      final defaults = buildEditorDefaultsFromRows(
        settings: const <String, String>{},
        allActiveAccounts: <Account>[
          acc('a1', FireflyAccountTypes.asset),
          acc('c1', FireflyAccountTypes.cash),
          acc('l1', FireflyAccountTypes.liability),
          acc('l2', FireflyAccountTypes.liabilities),
          acc('e1', FireflyAccountTypes.expense),
        ],
        categories: const <Category>[],
        recentTx: const <Transaction>[],
        allTxForDelta: const <Transaction>[],
      );
      expect(defaults.accounts.map((a) => a.id).toList(), <String>['a1', 'l1', 'l2']);
    });

    test('queueAttachmentUpload rejects 0-byte file and clamps filename and title', () async {
      final tempDir = await Directory.systemTemp.createTemp('amberfly_att_test');
      const channel = MethodChannel('plugins.flutter.io/path_provider');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'getApplicationDocumentsDirectory') {
          return tempDir.path;
        }
        return null;
      });
      addTearDown(() async {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
        if (await tempDir.exists()) await tempDir.delete(recursive: true);
      });

      final emptyFile = File('${tempDir.path}/empty.pdf')..writeAsBytesSync(const <int>[]);
      await expectLater(
        () => local.queueAttachmentUpload(
          journalId: '123',
          sourceFilePath: emptyFile.path,
          filename: 'empty.pdf',
        ),
        throwsA(isA<FormatException>()),
      );
      final attDir = Directory('${tempDir.path}/attachments');
      expect(await attDir.list().toList(), isEmpty);

      final validFile = File('${tempDir.path}/valid.pdf')..writeAsBytesSync(<int>[1, 2, 3]);
      final created = await local.queueAttachmentUpload(
        journalId: '123',
        sourceFilePath: validFile.path,
        filename: '${'f' * 300}.pdf',
        title: 't' * 300,
      );
      expect(created.filename.length, FireflyTextUtils.maxShortNameLength);
      expect(created.filename.endsWith('.pdf'), isTrue);
      expect(created.title!.length, FireflyTextUtils.maxShortNameLength);
    });
  });
}
