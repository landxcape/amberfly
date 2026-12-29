import 'dart:convert';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_series_calculator.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_tags_bills_calculator.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/sync/data/models/sync_mappers.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transaction_local_mappers.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

Transaction _tx({
  required String id,
  required int amountMinor,
  List<String> tags = const <String>[],
}) {
  final now = DateTime.utc(2026, 12, 10);
  return Transaction(
    localId: id,
    type: TransactionTypes.withdrawal,
    date: now,
    amountMinor: amountMinor,
    currencyCode: 'USD',
    currencySymbol: r'$',
    currencyDecimalPlaces: 2,
    description: 'Tx $id',
    tagsJson: tags.isEmpty ? null : jsonEncode(tags),
    reconciled: false,
    isDeleted: false,
    splitCount: 1,
    syncState: SyncStates.synced,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  test('buildAnalysisTagBreakdown aggregates multi-tag expenses and sorts desc', () {
    final items = buildAnalysisTagBreakdown(
      expenses: <AnalysisResolvedTx>[
        AnalysisResolvedTx(
          tx: _tx(id: '1', amountMinor: 50000, tags: const ['trip:alps', 'fuel']),
          amountMinor: 50000,
        ),
        AnalysisResolvedTx(
          tx: _tx(id: '2', amountMinor: 20000, tags: const ['fuel']),
          amountMinor: 20000,
        ),
        AnalysisResolvedTx(
          tx: _tx(id: '3', amountMinor: 10000, tags: const []),
          amountMinor: 10000,
        ),
      ],
      totalExpenseMinor: 80000,
    );

    expect(items.length, 2);
    expect(items[0].tag, 'fuel');
    expect(items[0].amountMinor, 70000);
    expect(items[0].transactionCount, 2);
    expect(items[1].tag, 'trip:alps');
    expect(items[1].amountMinor, 50000);
    expect(items[1].transactionCount, 1);
  });

  test('SyncMappers.mapTag maps Firefly III TagModel and skips empty tags', () {
    final syncedAt = DateTime.utc(2026, 12, 27);
    final mapped = SyncMappers.mapTag(
      <String, dynamic>{
        'id': '42',
        'attributes': <String, dynamic>{
          'tag': 'groceries',
          'description': 'Weekly food shopping',
          'date': '2026-12-01',
          'updated_at': '2026-12-20T10:00:00+00:00',
        },
      },
      syncedAt,
    );

    expect(mapped, isNotNull);
    expect(mapped!.id.value, '42');
    expect(mapped.tag.value, 'groceries');
    expect(mapped.description.value, 'Weekly food shopping');
    expect(mapped.date.value, '2026-12-01');
    expect(mapped.syncedAt.value, syncedAt);

    expect(
      SyncMappers.mapTag(
        <String, dynamic>{
          'id': '43',
          'attributes': <String, dynamic>{'tag': '   '},
        },
        syncedAt,
      ),
      isNull,
    );
  });

  test('SyncMappers.mapBill maps Firefly III BillProperties and buildAnalysisBills classifies paid/upcoming/missed', () {
    final syncedAt = DateTime.utc(2026, 12, 27);
    final companion = SyncMappers.mapBill(
      <String, dynamic>{
        'id': '7',
        'attributes': <String, dynamic>{
          'name': 'Internet',
          'active': true,
          'currency_code': 'USD',
          'currency_symbol': r'$',
          'currency_decimal_places': 2,
          'amount_min': '1400.00',
          'amount_max': '1600.00',
          'amount_avg': '1500.00',
          'repeat_freq': 'monthly',
          'next_expected_match': '2026-12-29T00:00:00+00:00',
          'paid_dates': <Map<String, dynamic>>[
            <String, dynamic>{'date': '2026-12-05T00:00:00+00:00'},
          ],
          'pay_dates': <String>['2026-12-29T00:00:00+00:00'],
          'order': 1,
        },
      },
      syncedAt,
    );
    expect(companion, isNotNull);
    expect(companion!.name.value, 'Internet');
    expect(companion.amountAvgMinor.value, 150000);

    final range = PeriodRange(
      mode: PeriodMode.monthly,
      anchor: DateTime(2026, 12, 1),
      start: DateTime(2026, 12, 1),
      endExclusive: DateTime(2027, 1, 1),
    );
    final bills = <Bill>[
      Bill(
        id: '1',
        name: 'Rent',
        active: true,
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
        amountMinMinor: 1000000,
        amountMaxMinor: 1000000,
        amountAvgMinor: 1000000,
        repeatFreq: 'monthly',
        paidDatesJson: jsonEncode(<String>['2026-12-03T00:00:00.000Z']),
        order: 1,
      ),
      Bill(
        id: '2',
        name: 'Cloud Hosting',
        active: true,
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
        amountMinMinor: 280000,
        amountMaxMinor: 280000,
        amountAvgMinor: 280000,
        repeatFreq: 'monthly',
        payDatesJson: jsonEncode(<String>['2026-12-28T00:00:00.000Z']),
        order: 2,
      ),
      Bill(
        id: '3',
        name: 'Auto Loan',
        active: true,
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
        amountMinMinor: 1200000,
        amountMaxMinor: 1200000,
        amountAvgMinor: 1200000,
        repeatFreq: 'monthly',
        payDatesJson: jsonEncode(<String>['2026-12-10T00:00:00.000Z']),
        order: 3,
      ),
    ];

    final evaluated = buildAnalysisBills(
      range: range,
      bills: bills,
      now: DateTime(2026, 12, 27),
    );
    expect(evaluated[0].status, BillPeriodStatus.paid);
    expect(evaluated[1].status, BillPeriodStatus.upcoming);
    expect(evaluated[2].status, BillPeriodStatus.missed);
  });

  test('tag filter matches exact JSON element without substring collision', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);

    final now = DateTime.utc(2026, 12, 10);
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 't1',
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 1000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Hotel booking',
            tagsJson: Value(jsonEncode(const ['travel'])),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 't2',
            type: TransactionTypes.withdrawal,
            date: now,
            amountMinor: 2000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Annual trip',
            tagsJson: Value(jsonEncode(const ['travel-2026'])),
            createdAt: now,
            updatedAt: now,
          ),
        );

    final rows = await buildFilteredTransactionsQuery(
      db,
      const TransactionFilter(tag: 'travel'),
    ).get();
    expect(rows.map((r) => r.localId).toList(), <String>['t1']);
  });
}
