import 'dart:convert';

import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_snapshot_codec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('BackupSnapshotCodec round-trips bills, piggy_banks, and tags', () {
    final now = DateTime.utc(2026, 12, 27, 10, 0);
    final bill = Bill(
      id: 'b-1',
      name: 'Fiber Internet',
      active: true,
      currencyCode: 'USD',
      currencySymbol: r'$',
      currencyDecimalPlaces: 2,
      amountMinMinor: 6000,
      amountMaxMinor: 6500,
      amountAvgMinor: 6250,
      repeatFreq: 'monthly',
      nextExpectedMatch: DateTime.utc(2027, 1, 5),
      paidDatesJson: jsonEncode(const <String>['2026-12-05T00:00:00.000Z']),
      payDatesJson: jsonEncode(const <String>['2027-01-05T00:00:00.000Z']),
      order: 1,
      notes: 'Auto-debit',
      updatedAt: '2026-12-20T00:00:00+00:00',
      syncedAt: now,
    );
    final piggy = PiggyBank(
      id: 'p-1',
      name: 'Emergency Reserve',
      accountId: 'a-1',
      accountName: 'Main Savings',
      currencyCode: 'USD',
      currencySymbol: r'$',
      currencyDecimalPlaces: 2,
      targetAmountMinor: 500000,
      currentAmountMinor: 250000,
      leftToSaveMinor: 250000,
      percentage: 50,
      active: true,
      order: 2,
      notes: '6-month buffer',
      updatedAt: '2026-12-21T00:00:00+00:00',
      syncedAt: now,
    );
    final tag = Tag(
      id: 't-1',
      tag: 'groceries',
      description: 'Household food',
      date: '2026-12-01',
      updatedAt: '2026-12-22T00:00:00+00:00',
      syncedAt: now,
    );

    final encoded = jsonEncode(
      BackupSnapshotCodec.encodeSnapshotPayload(
        exportedAt: now,
        currencies: const <Currency>[],
        accounts: const <Account>[],
        accountMeta: const <AccountMetaData>[],
        categories: const <Category>[],
        bills: <Bill>[bill],
        piggyBanks: <PiggyBank>[piggy],
        tags: <Tag>[tag],
        transactions: const <Transaction>[],
        syncQueue: const <SyncQueueData>[],
        appSettings: const <AppSetting>[],
      ),
    );

    final parsed = BackupSnapshotCodec.validateAndParseSnapshot(encoded);
    expect(parsed.bills, hasLength(1));
    expect(parsed.bills.single.id.value, 'b-1');
    expect(parsed.bills.single.name.value, 'Fiber Internet');
    expect(parsed.bills.single.amountAvgMinor.value, 6250);

    expect(parsed.piggyBanks, hasLength(1));
    expect(parsed.piggyBanks.single.id.value, 'p-1');
    expect(parsed.piggyBanks.single.currentAmountMinor.value, 250000);
    expect(parsed.piggyBanks.single.percentage.value, 50);

    expect(parsed.tags, hasLength(1));
    expect(parsed.tags.single.id.value, 't-1');
    expect(parsed.tags.single.tag.value, 'groceries');
    expect(parsed.tags.single.description.value, 'Household food');
  });

  test('BackupSnapshotCodec accepts legacy v1 snapshots without bills, piggy_banks, or tags', () {
    final legacy = jsonEncode(<String, dynamic>{
      'format_version': '1',
      'exported_at': '2026-12-01T00:00:00.000Z',
      'currencies': const <dynamic>[],
      'accounts': const <dynamic>[],
      'account_meta': const <dynamic>[],
      'categories': const <dynamic>[],
      'transactions': const <dynamic>[],
      'sync_queue': const <dynamic>[],
      'app_settings': const <dynamic>[],
    });

    final parsed = BackupSnapshotCodec.validateAndParseSnapshot(legacy);
    expect(parsed.bills, isEmpty);
    expect(parsed.piggyBanks, isEmpty);
    expect(parsed.tags, isEmpty);
  });
}
