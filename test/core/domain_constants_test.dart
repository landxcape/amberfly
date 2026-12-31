import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FireflyAccountTypes', () {
    test('isLiability and isAssetOrLiability handle singular/plural', () {
      expect(FireflyAccountTypes.isLiability(FireflyAccountTypes.liability), isTrue);
      expect(FireflyAccountTypes.isLiability(FireflyAccountTypes.liabilities), isTrue);
      expect(FireflyAccountTypes.isLiability(FireflyAccountTypes.asset), isFalse);
      expect(FireflyAccountTypes.isLiability(FireflyAccountTypes.cash), isFalse);

      expect(FireflyAccountTypes.isAssetOrLiability(FireflyAccountTypes.asset), isTrue);
      expect(FireflyAccountTypes.isAssetOrLiability(FireflyAccountTypes.liability), isTrue);
      expect(FireflyAccountTypes.isAssetOrLiability(FireflyAccountTypes.liabilities), isTrue);
      expect(FireflyAccountTypes.isAssetOrLiability(FireflyAccountTypes.expense), isFalse);
      expect(FireflyAccountTypes.isAssetOrLiability(FireflyAccountTypes.cash), isFalse);
    });

    test('isWalletSelectableForType matches transaction type rules', () {
      expect(
        FireflyAccountTypes.isWalletSelectableForType(
          FireflyAccountTypes.asset,
          TransactionTypes.reconciliation,
        ),
        isTrue,
      );
      expect(
        FireflyAccountTypes.isWalletSelectableForType(
          FireflyAccountTypes.liability,
          TransactionTypes.reconciliation,
        ),
        isFalse,
      );
      for (final txType in TransactionTypes.userEditable) {
        expect(
          FireflyAccountTypes.isWalletSelectableForType(FireflyAccountTypes.asset, txType),
          isTrue,
        );
        expect(
          FireflyAccountTypes.isWalletSelectableForType(FireflyAccountTypes.liability, txType),
          isTrue,
        );
        expect(
          FireflyAccountTypes.isWalletSelectableForType(FireflyAccountTypes.liabilities, txType),
          isTrue,
        );
        expect(
          FireflyAccountTypes.isWalletSelectableForType(FireflyAccountTypes.cash, txType),
          isFalse,
        );
        expect(
          FireflyAccountTypes.isWalletSelectableForType(FireflyAccountTypes.expense, txType),
          isFalse,
        );
        expect(
          FireflyAccountTypes.isWalletSelectableForType(FireflyAccountTypes.revenue, txType),
          isFalse,
        );
      }
      expect(
        FireflyAccountTypes.isWalletSelectableForType(
          FireflyAccountTypes.asset,
          TransactionTypes.openingBalance,
        ),
        isFalse,
      );
    });

    test('canTransferBetween allows only asset-asset or liability-liability', () {
      expect(
        FireflyAccountTypes.canTransferBetween(
          FireflyAccountTypes.asset,
          FireflyAccountTypes.asset,
        ),
        isTrue,
      );
      expect(
        FireflyAccountTypes.canTransferBetween(
          FireflyAccountTypes.liability,
          FireflyAccountTypes.liabilities,
        ),
        isTrue,
      );
      expect(
        FireflyAccountTypes.canTransferBetween(
          FireflyAccountTypes.asset,
          FireflyAccountTypes.liability,
        ),
        isFalse,
      );
      expect(
        FireflyAccountTypes.canTransferBetween(
          FireflyAccountTypes.liability,
          FireflyAccountTypes.asset,
        ),
        isFalse,
      );
      expect(
        FireflyAccountTypes.canTransferBetween(
          FireflyAccountTypes.cash,
          FireflyAccountTypes.cash,
        ),
        isFalse,
      );
    });
  });

  group('FireflyTextUtils', () {
    test('strips control characters in sanitize and compare helpers', () {
      expect(
        FireflyTextUtils.sanitizeDescription(' a\tb\x15c\x1Ed\r\ne  f '),
        'a b c d e f',
      );
      expect(
        FireflyTextUtils.normalizeDescriptionForCompare(' a\tb\x15c\x1Ed\r\ne '),
        'abcde',
      );
    });

    test('truncates safely without splitting UTF-16 surrogate pairs', () {
      const emoji = '\u{1F600}'; // 2 UTF-16 code units
      final desc = '${'a' * 999}$emoji';
      final clampedDesc = FireflyTextUtils.clampDescription(desc);
      expect(clampedDesc, 'a' * 999);
      expect(clampedDesc.length, 999);

      final name = '${'b' * 254}$emoji';
      expect(FireflyTextUtils.clampShortName(name), 'b' * 254);

      final catName = '${'c' * 99}$emoji';
      expect(FireflyTextUtils.clampCategoryName(catName), 'c' * 99);

      final notes = '${'n' * 32767}$emoji';
      expect(FireflyTextUtils.clampNotes(notes).length, 32767);

      final catNotes = '${'m' * 65534}$emoji';
      expect(FireflyTextUtils.clampCategoryNotes(catNotes).length, 65534);
    });

    test('clampFilename preserves extension and stays surrogate-safe', () {
      const emoji = '\u{1F600}';
      final raw = '${'f' * 260}.pdf';
      final clamped = FireflyTextUtils.clampFilename(raw);
      expect(clamped, '${'f' * 251}.pdf');
      expect(clamped.length, FireflyTextUtils.maxShortNameLength);

      final keepEmoji = '${'f' * 249}$emoji${'g' * 20}.pdf';
      expect(FireflyTextUtils.clampFilename(keepEmoji), '${'f' * 249}$emoji.pdf');

      final splitEmoji = '${'f' * 250}$emoji.pdf';
      final splitClamped = FireflyTextUtils.clampFilename(splitEmoji);
      expect(splitClamped, '${'f' * 250}.pdf');
      expect(splitClamped.length, 254);

      expect(FireflyTextUtils.clampFilename(' .gitignore '), '.gitignore');
      final longDotfile = '.${'x' * 300}';
      expect(FireflyTextUtils.clampFilename(longDotfile).length, 255);
    });

    test('clampTags sanitizes, clamps length, deduplicates, drops empty, caps count', () {
      final raw = <String>[
        '  ',
        '\t\x15\x1E',
        'alpha\tbeta',
        'alpha beta',
        'x' * 300,
        for (var i = 0; i < 270; i++) 'tag_$i',
      ];
      final tags = FireflyTextUtils.clampTags(raw);
      expect(tags.length, FireflyTextUtils.maxTagCount);
      expect(tags[0], 'alpha beta');
      expect(tags[1], 'x' * 255);
      expect(tags[2], 'tag_0');
      expect(tags.toSet().length, tags.length);
    });

    test('normalizeCategoryColor strips leading # and rejects invalid hex', () {
      expect(FireflyTextUtils.normalizeCategoryColor(' #a1B2c3 '), 'a1B2c3');
      expect(FireflyTextUtils.normalizeCategoryColor('00ff99'), '00ff99');
      expect(FireflyTextUtils.normalizeCategoryColor('##a1b2c3'), isNull);
      expect(FireflyTextUtils.normalizeCategoryColor('#abc'), isNull);
      expect(FireflyTextUtils.normalizeCategoryColor('#12345g'), isNull);
      expect(FireflyTextUtils.normalizeCategoryColor('   '), isNull);
      expect(FireflyTextUtils.normalizeCategoryColor(null), isNull);
    });

    test('isAmountWithinLimit enforces exact BigInt boundary across decimals', () {
      // 2 decimals: 10019092019.99 valid, 10019092020.00 invalid
      expect(
        FireflyTextUtils.isAmountWithinLimit(1001909201999, decimalPlaces: 2),
        isTrue,
      );
      expect(
        FireflyTextUtils.isAmountWithinLimit(-1001909201999, decimalPlaces: 2),
        isTrue,
      );
      expect(
        FireflyTextUtils.isAmountWithinLimit(1001909202000, decimalPlaces: 2),
        isFalse,
      );
      expect(
        FireflyTextUtils.isAmountWithinLimit(-1001909202000, decimalPlaces: 2),
        isFalse,
      );

      // 0 decimals
      expect(
        FireflyTextUtils.isAmountWithinLimit(10019092019, decimalPlaces: 0),
        isTrue,
      );
      expect(
        FireflyTextUtils.isAmountWithinLimit(10019092020, decimalPlaces: 0),
        isFalse,
      );

      // 3 decimals
      expect(
        FireflyTextUtils.isAmountWithinLimit(10019092019999, decimalPlaces: 3),
        isTrue,
      );
      expect(
        FireflyTextUtils.isAmountWithinLimit(10019092020000, decimalPlaces: 3),
        isFalse,
      );

      // negative decimalPlaces treated as 0
      expect(
        FireflyTextUtils.isAmountWithinLimit(10019092019, decimalPlaces: -1),
        isTrue,
      );
      expect(
        FireflyTextUtils.isAmountWithinLimit(10019092020, decimalPlaces: -1),
        isFalse,
      );
    });
  });
}
