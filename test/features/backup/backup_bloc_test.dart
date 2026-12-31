import 'dart:convert';
import 'dart:io';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_local_data_source.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_snapshot_codec.dart';
import 'package:amberfly/features/backup/data/repositories/backup_repository_impl.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:amberfly/features/backup/domain/usecases/commit_csv_import_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/export_csv_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/export_snapshot_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/get_backup_summary_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/preview_csv_import_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/restore_snapshot_usecase.dart';
import 'package:amberfly/features/backup/presentation/bloc/backup_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:csv/csv.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetBackupSummaryUseCase extends Mock implements GetBackupSummaryUseCase {}

class _MockExportCsvUseCase extends Mock implements ExportCsvUseCase {}

class _MockExportSnapshotUseCase extends Mock implements ExportSnapshotUseCase {}

class _MockRestoreSnapshotUseCase extends Mock implements RestoreSnapshotUseCase {}

class _MockPreviewCsvImportUseCase extends Mock implements PreviewCsvImportUseCase {}

class _MockCommitCsvImportUseCase extends Mock implements CommitCsvImportUseCase {}

class _MockBackupLocalDataSource extends Mock implements BackupLocalDataSource {}

void main() {
  const sampleSummary = BackupSummaryEntity(
    transactionCount: 12,
    accountCount: 3,
    categoryCount: 4,
    pendingSyncCount: 1,
  );

  const restoredSummary = BackupSummaryEntity(
    transactionCount: 2,
    accountCount: 1,
    categoryCount: 1,
    pendingSyncCount: 0,
  );

  late _MockGetBackupSummaryUseCase mockGetSummary;
  late _MockExportCsvUseCase mockExportCsv;
  late _MockExportSnapshotUseCase mockExportSnapshot;
  late _MockRestoreSnapshotUseCase mockRestoreSnapshot;
  late _MockPreviewCsvImportUseCase mockPreviewCsv;
  late _MockCommitCsvImportUseCase mockCommitCsv;

  setUp(() {
    mockGetSummary = _MockGetBackupSummaryUseCase();
    mockExportCsv = _MockExportCsvUseCase();
    mockExportSnapshot = _MockExportSnapshotUseCase();
    mockRestoreSnapshot = _MockRestoreSnapshotUseCase();
    mockPreviewCsv = _MockPreviewCsvImportUseCase();
    mockCommitCsv = _MockCommitCsvImportUseCase();
  });

  BackupBloc buildBloc() => BackupBloc(
        mockGetSummary,
        mockExportCsv,
        mockExportSnapshot,
        mockRestoreSnapshot,
        mockPreviewCsv,
        mockCommitCsv,
      );

  group('BackupBloc', () {
    blocTest<BackupBloc, BackupState>(
      'emits [BackupLoading, BackupLoaded] when started succeeds',
      build: () {
        when(() => mockGetSummary()).thenAnswer((_) async => const Right(sampleSummary));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const BackupEvent.started()),
      expect: () => const <BackupState>[
        BackupLoading(),
        BackupLoaded(summary: sampleSummary),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'emits [BackupLoading, BackupError] when started fails',
      build: () {
        when(() => mockGetSummary()).thenAnswer(
          (_) async => const Left(AppError.storage('Database read failed')),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const BackupEvent.started()),
      expect: () => const <BackupState>[
        BackupLoading(),
        BackupError('Database read failed'),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'exports CSV and updates lastExportedPath',
      build: () {
        when(() => mockExportCsv()).thenAnswer((_) async => const Right('/tmp/amberfly_transactions.csv'));
        return buildBloc();
      },
      seed: () => const BackupLoaded(summary: sampleSummary),
      act: (bloc) => bloc.add(const BackupEvent.exportCsvPressed()),
      expect: () => <BackupState>[
        const BackupLoaded(
          summary: sampleSummary,
          activity: BackupActivity.exportingCsv,
        ),
        BackupLoaded(
          summary: sampleSummary.copyWith(lastExportedPath: '/tmp/amberfly_transactions.csv'),
          effect: const BackupEffect.exportSucceeded(),
        ),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'emits BackupFailed effect when snapshot export fails',
      build: () {
        when(() => mockExportSnapshot()).thenAnswer(
          (_) async => const Left(AppError.storage('Disk full')),
        );
        return buildBloc();
      },
      seed: () => const BackupLoaded(summary: sampleSummary),
      act: (bloc) => bloc.add(const BackupEvent.exportSnapshotPressed()),
      expect: () => const <BackupState>[
        BackupLoaded(
          summary: sampleSummary,
          activity: BackupActivity.exportingSnapshot,
        ),
        BackupLoaded(
          summary: sampleSummary,
          effect: BackupEffect.failed('Disk full'),
        ),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'restores snapshot, reloads summary, and reports restored count',
      build: () {
        when(() => mockRestoreSnapshot('{"ok":true}')).thenAnswer((_) async => const Right(2));
        when(() => mockGetSummary()).thenAnswer((_) async => const Right(restoredSummary));
        return buildBloc();
      },
      seed: () => const BackupLoaded(summary: sampleSummary),
      act: (bloc) => bloc.add(const BackupEvent.restoreSnapshotSubmitted('{"ok":true}')),
      expect: () => const <BackupState>[
        BackupLoaded(
          summary: sampleSummary,
          activity: BackupActivity.restoring,
        ),
        BackupLoaded(
          summary: restoredSummary,
          effect: BackupEffect.restoreSucceeded(2),
        ),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'preserves summary and emits validation error when restore fails',
      build: () {
        when(() => mockRestoreSnapshot('bad')).thenAnswer(
          (_) async => const Left(AppError.validation('Invalid JSON syntax')),
        );
        return buildBloc();
      },
      seed: () => const BackupLoaded(summary: sampleSummary),
      act: (bloc) => bloc.add(const BackupEvent.restoreSnapshotSubmitted('bad')),
      expect: () => const <BackupState>[
        BackupLoaded(
          summary: sampleSummary,
          activity: BackupActivity.restoring,
        ),
        BackupLoaded(
          summary: sampleSummary,
          effect: BackupEffect.failed('Invalid JSON syntax'),
        ),
      ],
    );

    const samplePreview = CsvImportPreviewEntity(
      totalRows: 3,
      newCount: 1,
      updateCount: 1,
      unchangedCount: 1,
      skippedCount: 0,
      sampleRows: <CsvImportRowPreview>[],
      warnings: <String>[],
      cachedTransactionCount: 10,
    );

    const sampleImportResult = CsvImportResultEntity(
      insertedCount: 1,
      updatedCount: 1,
      unchangedCount: 1,
      skippedCount: 0,
    );

    blocTest<BackupBloc, BackupState>(
      'previews CSV and stores pendingCsvRaw',
      build: () {
        when(() => mockPreviewCsv('csv-data')).thenAnswer((_) async => const Right(samplePreview));
        return buildBloc();
      },
      seed: () => const BackupLoaded(summary: sampleSummary),
      act: (bloc) => bloc.add(const BackupEvent.csvImportPreviewRequested('csv-data')),
      expect: () => const <BackupState>[
        BackupLoaded(
          summary: sampleSummary,
          activity: BackupActivity.previewingCsv,
        ),
        BackupLoaded(
          summary: sampleSummary,
          pendingCsvRaw: 'csv-data',
          effect: BackupEffect.csvPreviewReady(samplePreview),
        ),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'commits pending CSV, reloads summary, and reports result',
      build: () {
        when(() => mockCommitCsv('csv-data')).thenAnswer((_) async => const Right(sampleImportResult));
        when(() => mockGetSummary()).thenAnswer((_) async => const Right(restoredSummary));
        return buildBloc();
      },
      seed: () => const BackupLoaded(
        summary: sampleSummary,
        pendingCsvRaw: 'csv-data',
        effect: BackupEffect.csvPreviewReady(samplePreview),
      ),
      act: (bloc) => bloc.add(const BackupEvent.csvImportConfirmed()),
      expect: () => const <BackupState>[
        BackupLoaded(
          summary: sampleSummary,
          activity: BackupActivity.importingCsv,
          pendingCsvRaw: 'csv-data',
        ),
        BackupLoaded(
          summary: restoredSummary,
          effect: BackupEffect.csvImported(sampleImportResult),
        ),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'clears preview effect and pendingCsvRaw when cancelled',
      build: buildBloc,
      seed: () => const BackupLoaded(
        summary: sampleSummary,
        pendingCsvRaw: 'csv-data',
        effect: BackupEffect.csvPreviewReady(samplePreview),
      ),
      act: (bloc) => bloc.add(const BackupEvent.csvImportCancelled()),
      expect: () => const <BackupState>[
        BackupLoaded(summary: sampleSummary),
      ],
    );

    blocTest<BackupBloc, BackupState>(
      'clears effect on feedbackCleared',
      build: buildBloc,
      seed: () => const BackupLoaded(
        summary: sampleSummary,
        effect: BackupEffect.exportSucceeded(),
      ),
      act: (bloc) => bloc.add(const BackupEvent.feedbackCleared()),
      expect: () => const <BackupState>[
        BackupLoaded(summary: sampleSummary),
      ],
    );
  });

  group('BackupLocalDataSourceImpl.buildTransactionsCsv', () {
    test('encodes Firefly-aligned columns, excludes tombstones, uses exact decimals', () {
      final now = DateTime.utc(2026, 12, 25, 10, 30);
      final transactions = <Transaction>[
        Transaction(
          localId: 'tx-1',
          externalId: 'ext-1',
          type: 'withdrawal',
          date: now,
          amountMinor: 12345,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currencyDecimalPlaces: 2,
          sourceName: 'Checking',
          destinationName: 'Grocer, Inc.',
          categoryName: 'Groceries',
          description: 'Weekly shop',
          notes: 'Milk & bread',
          tagsJson: jsonEncode(<String>['food', 'weekly']),
          reconciled: false,
          isDeleted: false,
          splitCount: 1,
          syncState: 'synced',
          createdAt: now,
          updatedAt: now,
        ),
        Transaction(
          localId: 'tx-deleted',
          type: 'withdrawal',
          date: now,
          amountMinor: 999,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currencyDecimalPlaces: 2,
          description: 'Deleted tombstone',
          reconciled: false,
          isDeleted: true,
          splitCount: 1,
          syncState: 'pending',
          createdAt: now,
          updatedAt: now,
        ),
        Transaction(
          localId: 'tx-jpy',
          type: 'deposit',
          date: now,
          amountMinor: 500,
          currencyCode: 'JPY',
          currencySymbol: '¥',
          currencyDecimalPlaces: 0,
          destinationName: 'Savings',
          description: 'Rebate',
          reconciled: false,
          isDeleted: false,
          splitCount: 1,
          syncState: 'synced',
          createdAt: now,
          updatedAt: now,
        ),
      ];

      final encoded = BackupLocalDataSourceImpl.buildTransactionsCsv(transactions);
      final decoded = Csv().decode(encoded);

      expect(decoded.length, 3);
      expect(decoded.first, BackupLocalDataSourceImpl.csvHeaders);
      expect(
        decoded[1],
        <String>[
          'withdrawal',
          '2026-12-25T10:30:00.000Z',
          '123.45',
          'USD',
          'Checking',
          'Grocer, Inc.',
          'Groceries',
          'Weekly shop',
          'Milk & bread',
          'ext-1',
          'food, weekly',
        ],
      );
      expect(
        decoded[2],
        <String>[
          'deposit',
          '2026-12-25T10:30:00.000Z',
          '500',
          'JPY',
          '',
          'Savings',
          '',
          'Rebate',
          '',
          '',
          '',
        ],
      );
    });
  });

  group('Snapshot validation', () {
    test('rejects invalid JSON, wrong format_version, and missing required keys', () {
      expect(
        () => BackupLocalDataSourceImpl.validateAndParseSnapshot(''),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => BackupLocalDataSourceImpl.validateAndParseSnapshot('{bad'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => BackupLocalDataSourceImpl.validateAndParseSnapshot(
          jsonEncode(<String, dynamic>{'format_version': '999'}),
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => BackupLocalDataSourceImpl.validateAndParseSnapshot(
          jsonEncode(<String, dynamic>{
            'format_version': AppConstants.backupFormatVersion,
            'currencies': <dynamic>[],
          }),
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('BackupRepositoryImpl returns validation AppError without touching data source', () async {
      final mockLocal = _MockBackupLocalDataSource();
      final repo = BackupRepositoryImpl(mockLocal);

      final result = await repo.restoreJsonSnapshot('{"format_version":"2"}');

      expect(result.isLeft(), isTrue);
      result.fold(
        (error) => expect(error, isA<ValidationError>()),
        (_) => fail('Expected Left(ValidationError)'),
      );
      verifyNever(() => mockLocal.restoreJsonSnapshot(any()));
    });

    test('round-trips budgets, budget_limits, and transaction budget fields via export and restore', () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final tempDir = await Directory.systemTemp.createTemp('amberfly_backup_test_');
      addTearDown(() => tempDir.delete(recursive: true));

      final now = DateTime.utc(2026, 12, 27, 10, 0);
      final limitStart = DateTime.utc(2026, 12, 1);
      final limitEnd = DateTime.utc(2026, 12, 31, 23, 59, 59);

      await db.into(db.budgets).insert(
            BudgetsCompanion.insert(
              id: 'b1',
              name: 'Groceries',
            ),
          );
      await db.into(db.budgetLimits).insert(
            BudgetLimitsCompanion.insert(
              id: 'bl1',
              budgetId: 'b1',
              start: limitStart,
              end: limitEnd,
              currencyCode: 'USD',
              currencySymbol: r'$',
              amountMinor: 50000,
            ),
          );
      await db.into(db.transactions).insert(
            TransactionsCompanion.insert(
              localId: 'tx1',
              type: 'withdrawal',
              date: now,
              amountMinor: 4250,
              currencyCode: 'USD',
              currencySymbol: r'$',
              description: 'Market',
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db.update(db.transactions).write(
            const TransactionsCompanion(
              budgetId: Value('b1'),
              budgetName: Value('Groceries'),
            ),
          );

      final ds = BackupLocalDataSourceImpl(
        db,
        shareFile: (_, {required mimeType, required text}) async {},
        tempDirProvider: () async => tempDir,
        clock: () => now,
      );

      final exportedPath = await ds.exportJsonSnapshot();
      final exportedJson = await File(exportedPath).readAsString();
      final decoded = jsonDecode(exportedJson) as Map<String, dynamic>;
      expect((decoded['budgets'] as List<dynamic>).length, 1);
      expect((decoded['budget_limits'] as List<dynamic>).length, 1);
      final txJson = (decoded['transactions'] as List<dynamic>).single as Map<String, dynamic>;
      expect(txJson['budget_id'], 'b1');
      expect(txJson['budget_name'], 'Groceries');

      await db.clearAllData();
      expect(await db.select(db.budgets).get(), isEmpty);
      expect(await db.select(db.budgetLimits).get(), isEmpty);

      final restoredCount = await ds.restoreJsonSnapshot(exportedJson);
      expect(restoredCount, 1);

      final budgets = await db.select(db.budgets).get();
      expect(budgets.single.id, 'b1');
      expect(budgets.single.name, 'Groceries');

      final limits = await db.select(db.budgetLimits).get();
      expect(limits.single.id, 'bl1');
      expect(limits.single.budgetId, 'b1');
      expect(limits.single.amountMinor, 50000);

      final txs = await db.select(db.transactions).get();
      expect(txs.single.budgetId, 'b1');
      expect(txs.single.budgetName, 'Groceries');
    });

    test('parses legacy v1 snapshot JSON missing budgets, budget_limits, and tx budget fields', () {
      final now = DateTime.utc(2026, 12, 25, 12, 0).toIso8601String();
      final legacyJson = jsonEncode(<String, dynamic>{
        'format_version': AppConstants.backupFormatVersion,
        'exported_at': now,
        'currencies': <dynamic>[],
        'accounts': <dynamic>[],
        'account_meta': <dynamic>[],
        'categories': <dynamic>[],
        'transactions': <dynamic>[
          <String, dynamic>{
            'local_id': 'legacy-1',
            'type': 'withdrawal',
            'date': now,
            'amount_minor': 1200,
            'currency_code': 'USD',
            'currency_symbol': r'$',
            'description': 'Legacy tx',
            'created_at': now,
            'updated_at': now,
          },
        ],
        'sync_queue': <dynamic>[],
        'app_settings': <dynamic>[],
      });

      final parsed = BackupSnapshotCodec.validateAndParseSnapshot(legacyJson);
      expect(parsed.budgets, isEmpty);
      expect(parsed.budgetLimits, isEmpty);
      expect(parsed.transactions.single.budgetId.value, isNull);
      expect(parsed.transactions.single.budgetName.value, isNull);
    });
  });

  group('BackupLocalDataSourceImpl.commitCsvImport', () {
    test('stores per-row currency decimals/symbols and omits recon counterparty name in queue payload', () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      await db.batch((batch) {
        batch.insertAll(db.currencies, <CurrenciesCompanion>[
          CurrenciesCompanion.insert(
            id: 'cur-usd',
            code: 'USD',
            name: 'US Dollar',
            symbol: r'$',
            decimalPlaces: const Value(2),
          ),
          CurrenciesCompanion.insert(
            id: 'cur-jpy',
            code: 'JPY',
            name: 'Japanese Yen',
            symbol: '¥',
            decimalPlaces: const Value(0),
          ),
          CurrenciesCompanion.insert(
            id: 'cur-kwd',
            code: 'KWD',
            name: 'Kuwaiti Dinar',
            symbol: 'د.ك',
            decimalPlaces: const Value(3),
          ),
        ]);
        batch.insert(
          db.accounts,
          AccountsCompanion.insert(
            id: 'a1',
            name: 'Checking',
            type: 'asset',
            currencyCode: 'USD',
            currencySymbol: r'$',
            currencyName: const Value('US Dollar'),
          ),
        );
      });

      final ds = BackupLocalDataSourceImpl(
        db,
        shareFile: (_, {required mimeType, required text}) async {},
        clock: () => DateTime.utc(2026, 12, 25, 12, 0),
      );

      const csv = 'type,date,amount,currency_code,source_name,destination_name,description\n'
          'withdrawal,2026-12-25T08:00:00Z,500,JPY,Checking,Ramen Shop,Ramen\n'
          'withdrawal,2026-12-25T09:00:00Z,1.250,KWD,Checking,Cafe,Coffee\n'
          'reconciliation,2026-12-25T10:00:00Z,5.00,USD,Checking,Checking reconciliation (USD),Recon\n';

      final result = await ds.commitCsvImport(csv);
      expect(result.insertedCount, 3);
      expect(result.skippedCount, 0);

      final txs = await db.select(db.transactions).get();
      final jpyTx = txs.firstWhere((t) => t.currencyCode == 'JPY');
      expect(jpyTx.currencySymbol, '¥');
      expect(jpyTx.currencyDecimalPlaces, 0);
      expect(jpyTx.amountMinor, 500);

      final kwdTx = txs.firstWhere((t) => t.currencyCode == 'KWD');
      expect(kwdTx.currencySymbol, 'د.ك');
      expect(kwdTx.currencyDecimalPlaces, 3);
      expect(kwdTx.amountMinor, 1250);

      final queueRows = await db.select(db.syncQueue).get();
      final payloads = queueRows.map((q) {
        final decoded = jsonDecode(q.payloadJson) as Map<String, dynamic>;
        return (decoded['transactions'] as List<dynamic>).single
            as Map<String, dynamic>;
      }).toList();

      final jpyPayload = payloads.firstWhere((p) => p['currency_code'] == 'JPY');
      expect(jpyPayload['amount'], '500');
      final kwdPayload = payloads.firstWhere((p) => p['currency_code'] == 'KWD');
      expect(kwdPayload['amount'], '1.250');

      final reconPayload =
          payloads.firstWhere((p) => p['type'] == 'reconciliation');
      expect(reconPayload['source_id'], 'a1');
      expect(reconPayload['source_name'], 'Checking');
      expect(reconPayload.containsKey('destination_id'), isFalse);
      expect(reconPayload.containsKey('destination_name'), isFalse);
    });
  });
}
