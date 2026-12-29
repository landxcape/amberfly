import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/presentation/widgets/account_group_section.dart';
import 'package:amberfly/features/accounts/presentation/widgets/liability_summary_card.dart';
import 'package:amberfly/features/accounts/presentation/widgets/piggy_banks_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.light,
    home: Scaffold(body: SingleChildScrollView(child: child)),
  );
}

AccountEntity _account({
  required String id,
  required String name,
  required String type,
  String? accountRole,
  bool includeNetWorth = true,
  bool active = true,
  int liveBalanceMinor = 0,
}) {
  return AccountEntity(
    id: id,
    name: name,
    type: type,
    accountRole: accountRole,
    includeNetWorth: includeNetWorth,
    active: active,
    currencyCode: 'USD',
    currencySymbol: r'$',
    currentBalanceMinor: liveBalanceMinor,
    liveBalanceMinor: liveBalanceMinor,
  );
}

void main() {
  group('AccountGroupSection account_role captions', () {
    testWidgets('shows native role labels, skips defaultAsset, and pairs with excluded_from_nw',
        (tester) async {
      final accounts = [
        _account(
          id: '1',
          name: 'Reserve',
          type: FireflyAccountTypes.asset,
          accountRole: 'savingAsset',
          includeNetWorth: false,
          liveBalanceMinor: 1518270,
        ),
        _account(
          id: '2',
          name: 'Credit Card',
          type: FireflyAccountTypes.asset,
          accountRole: 'ccAsset',
          liveBalanceMinor: -50000,
        ),
        _account(
          id: '3',
          name: 'Wallet',
          type: FireflyAccountTypes.cash,
          accountRole: 'cashWalletAsset',
          liveBalanceMinor: 20000,
        ),
        _account(
          id: '4',
          name: 'Checking',
          type: FireflyAccountTypes.asset,
          accountRole: 'defaultAsset',
          liveBalanceMinor: 100000,
        ),
        _account(
          id: '5',
          name: 'Auto Loan',
          type: FireflyAccountTypes.liability,
          includeNetWorth: false,
          liveBalanceMinor: -13098742,
        ),
      ];

      await tester.pumpWidget(
        _wrap(
          AccountGroupSection(
            title: 'Accounts',
            accounts: accounts,
            onAccountTap: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('accounts.native_role_saving · accounts.excluded_from_nw'),
        findsOneWidget,
      );
      expect(find.text('accounts.native_role_cc'), findsOneWidget);
      expect(find.text('accounts.native_role_cash'), findsOneWidget);
      expect(find.text('accounts.excluded_from_nw'), findsOneWidget);
      expect(find.text('defaultAsset'), findsNothing);
    });
  });

  group('LiabilitySummaryCard', () {
    final nominee = _account(
      id: 'nom-1',
      name: 'Auto Loan Escrow',
      type: FireflyAccountTypes.asset,
      accountRole: 'savingAsset',
      includeNetWorth: false,
      liveBalanceMinor: 1518270,
    );
    final liability = _account(
      id: 'loan-1',
      name: 'Auto Loan 1234',
      type: FireflyAccountTypes.liability,
      includeNetWorth: false,
      liveBalanceMinor: -13098742,
    );

    test('findPair returns null unless matching off-NW liability and savingAsset exist', () {
      expect(LiabilitySummaryCard.findPair([nominee]), isNull);
      expect(LiabilitySummaryCard.findPair([liability]), isNull);
      expect(
        LiabilitySummaryCard.findPair([
          nominee,
          _account(
            id: 'on-nw-loan',
            name: 'On NW Loan',
            type: FireflyAccountTypes.liability,
            includeNetWorth: true,
            liveBalanceMinor: -500000,
          ),
        ]),
        isNull,
      );
      expect(
        LiabilitySummaryCard.findPair([
          _account(
            id: 'on-nw-saving',
            name: 'On NW Saving',
            type: FireflyAccountTypes.asset,
            accountRole: 'savingAsset',
            includeNetWorth: true,
            liveBalanceMinor: 500000,
          ),
          liability,
        ]),
        isNull,
      );

      final pair = LiabilitySummaryCard.findPair([nominee, liability]);
      expect(pair?.nominee.id, 'nom-1');
      expect(pair?.liability.id, 'loan-1');
    });

    test('findPair avoids mis-pairing unrelated multiple off-NW accounts', () {
      final unrelatedSaving = _account(
        id: 'sav-2',
        name: 'Vacation Fund',
        type: FireflyAccountTypes.asset,
        accountRole: 'savingAsset',
        includeNetWorth: false,
        liveBalanceMinor: 50000,
      );
      final mortgage = _account(
        id: 'loan-2',
        name: 'Home Mortgage',
        type: FireflyAccountTypes.liability,
        includeNetWorth: false,
        liveBalanceMinor: -9000000,
      );

      expect(LiabilitySummaryCard.findPair([unrelatedSaving, nominee, mortgage, liability])?.liability.id, 'loan-1');
      expect(LiabilitySummaryCard.findPair([unrelatedSaving, _account(id: 'sav-3', name: 'Tax Reserve', type: FireflyAccountTypes.asset, accountRole: 'savingAsset', includeNetWorth: false), mortgage, _account(id: 'loan-3', name: 'Student Debt', type: FireflyAccountTypes.liability, includeNetWorth: false)]), isNull);
    });

    test('effectiveNetPayoffMinor computes |principal| - nominee', () {
      expect(
        LiabilitySummaryCard.effectiveNetPayoffMinor(
          liability: liability,
          nominee: nominee,
        ),
        11580472,
      );
    });

    testWidgets('renders amounts, neutral icon, and optional next due date', (tester) async {
      await tester.pumpWidget(
        _wrap(
          LiabilitySummaryCard(
            nominee: nominee,
            liability: liability,
            nextDueDate: DateTime(2027, 1, 15),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.account_balance_rounded), findsOneWidget);
      expect(find.text('accounts.loan_summary_title'), findsOneWidget);
      expect(find.text('Auto Loan Escrow'), findsOneWidget);
      expect(find.text('Auto Loan 1234'), findsOneWidget);
      expect(find.text('accounts.loan_net_payoff'), findsOneWidget);
      expect(find.textContaining('15,182.70'), findsOneWidget);
      expect(find.textContaining('130,987.42'), findsOneWidget);
      expect(find.textContaining('115,804.72'), findsOneWidget);
      expect(find.text('accounts.loan_next_due'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          LiabilitySummaryCard(
            nominee: nominee,
            liability: liability,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('accounts.loan_next_due'), findsNothing);
    });

    testWidgets('masks all amounts when obscured', (tester) async {
      await tester.pumpWidget(
        _wrap(
          LiabilitySummaryCard(
            nominee: nominee,
            liability: liability,
            obscured: true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('••••••'), findsNWidgets(3));
      expect(find.textContaining('15,182.70'), findsNothing);
      expect(find.textContaining('130,987.42'), findsNothing);
      expect(find.textContaining('115,804.72'), findsNothing);
    });
  });

  group('PiggyBanksCard', () {
    const activePiggy = PiggyBankSummaryItem(
      id: 'pb-1',
      name: 'Emergency Fund',
      accountName: 'Main Savings',
      currencyCode: 'USD',
      currencySymbol: r'$',
      currentAmountMinor: 5000000,
      targetAmountMinor: 10000000,
      percentage: 50,
      active: true,
    );
    const inactivePiggy = PiggyBankSummaryItem(
      id: 'pb-2',
      name: 'Archived Goal',
      currencyCode: 'USD',
      currencySymbol: r'$',
      currentAmountMinor: 100000,
      targetAmountMinor: 200000,
      percentage: 50,
      active: false,
    );

    testWidgets('is hidden when empty or all inactive', (tester) async {
      await tester.pumpWidget(_wrap(const PiggyBanksCard(piggyBanks: [])));
      await tester.pumpAndSettle();
      expect(find.text('accounts.piggy_banks_title'), findsNothing);

      await tester.pumpWidget(_wrap(const PiggyBanksCard(piggyBanks: [inactivePiggy])));
      await tester.pumpAndSettle();
      expect(find.text('accounts.piggy_banks_title'), findsNothing);
    });

    testWidgets('renders active piggy bank details and masks when obscured', (tester) async {
      await tester.pumpWidget(
        _wrap(const PiggyBanksCard(piggyBanks: [activePiggy, inactivePiggy])),
      );
      await tester.pumpAndSettle();

      expect(find.text('accounts.piggy_banks_title'), findsOneWidget);
      expect(find.text('Emergency Fund'), findsOneWidget);
      expect(find.text('Main Savings'), findsOneWidget);
      expect(find.text('Archived Goal'), findsNothing);
      expect(find.text('50%'), findsOneWidget);
      expect(find.textContaining('50,000.00'), findsOneWidget);
      expect(find.textContaining('100,000.00'), findsOneWidget);

      final bar = tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator));
      expect(bar.value, 0.5);

      await tester.pumpWidget(
        _wrap(const PiggyBanksCard(piggyBanks: [activePiggy], obscured: true)),
      );
      await tester.pumpAndSettle();

      expect(find.text('••%'), findsOneWidget);
      expect(find.text('••••••'), findsNWidgets(2));
      expect(find.textContaining('50,000.00'), findsNothing);
      expect(find.textContaining('100,000.00'), findsNothing);

      final obscuredBar =
          tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator));
      expect(obscuredBar.value, 0.0);
    });
  });
}
