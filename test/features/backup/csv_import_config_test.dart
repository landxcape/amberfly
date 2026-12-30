import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CsvImportConfig validation and templates', () {
    test('sampleTemplate round-trips strictly with all sections populated', () {
      final template = CsvImportConfig.sampleTemplate();
      final parsed = CsvImportConfig.parseJson(
        template.toPrettyJson(),
        strict: true,
      );

      expect(parsed.presetId, CsvImportPresetIds.custom);
      expect(parsed.columns.sourceName, 'SOURCE');
      expect(parsed.columns.destinationName, 'DESTINATION');
      expect(parsed.columns.currencyCode, 'CURRENCY');
      expect(parsed.columns.externalId, 'EXTERNAL_ID');
      expect(parsed.columns.tags, 'TAGS');
      expect(parsed.typeMapping['Credit'], TransactionTypes.deposit);
      expect(parsed.reconciliationCategories, <String>['Balance Adjustment']);
      expect(parsed.expenseCategoryAliases['Dining'], 'Food');
      expect(parsed.expenseAccountAliases['Dining'], 'Corner Cafe');
      expect(parsed.revenueAccountAliases['Payroll'], 'Employer');
      expect(parsed.rules, hasLength(1));
      expect(parsed.rules.first.when.notesContainsAny, <String>['refund']);
      expect(parsed.rules.first.then.setType, TransactionTypes.deposit);
    });

    test('strict mode rejects unknown keys and invalid types', () {
      expect(
        () => CsvImportConfig.parseJson(
          '{"columns":{"type":"type","date":"date","amount":"amount"},"dateFormat":"iso"}',
          strict: true,
        ),
        throwsFormatException,
      );
      expect(
        () => CsvImportConfig.parseJson(
          '{"columns":{"type":"type","date":"date","amount":"amount","unknown_col":"x"}}',
          strict: true,
        ),
        throwsFormatException,
      );
      expect(
        () => CsvImportConfig.parseJson(
          '{"columns":{"type":"type","date":"date","amount":"amount"},"type_mapping":{"In":"income"}}',
          strict: true,
        ),
        throwsFormatException,
      );
      expect(
        () => CsvImportConfig.parseJson(
          '{"columns":{"type":"type","date":"date","amount":"amount"},"rules":[{"when":{"bogus":"x"},"then":{}}]}',
          strict: true,
        ),
        throwsFormatException,
      );
      expect(
        () => CsvImportConfig.parseJson(
          '{"columns":{"type":"type","date":"date","amount":"amount"},"rules":[{"when":{"type":"withdrawal"},"then":{"set_type":"bad"}}]}',
          strict: true,
        ),
        throwsFormatException,
      );
      expect(
        () => CsvImportConfig.parseJson(
          '{"columns":{"type":"type","date":"date","amount":"amount"},"date_format":"YYYY-MM-DD"}',
          strict: true,
        ),
        throwsFormatException,
      );
      expect(
        CsvImportConfig.parseJson(
          '{"columns":{"type":"type","date":"date","amount":"amount"},"date_format":"dd/MM/yyyy HH:mm"}',
          strict: true,
        ).dateFormat,
        'dd/MM/yyyy HH:mm',
      );
    });

    test('non-strict mode preserves legacy configs without throwing', () {
      final parsed = CsvImportConfig.parseJson(
        '{"preset_id":"custom","name":"Legacy","future_key":123,'
        '"columns":{"type":"type","date":"date","amount":"amount","category":"cat"}}',
      );
      expect(parsed.name, 'Legacy');
      expect(parsed.columns.categoryName, 'cat');
    });

    test('hasCustomizations detects user data accurately', () {
      expect(CsvImportConfig.standardFirefly().hasCustomizations, isFalse);
      expect(CsvImportConfig.moneyManager().hasCustomizations, isTrue);
      expect(
        CsvImportConfig.standardFirefly()
            .copyWith(reconciliationCategories: const <String>['Adj'])
            .hasCustomizations,
        isTrue,
      );
    });
  });
}
