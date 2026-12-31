import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';
import 'package:amberfly/features/accounts/domain/usecases/get_account_transactions_usecase.dart';
import 'package:amberfly/features/accounts/presentation/bloc/account_details_bloc.dart';
import 'package:amberfly/features/accounts/presentation/screens/account_details_screen.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetAccountTransactions extends Mock
    implements GetAccountTransactionsUseCase {}

class _MockTransactionsRepository extends Mock
    implements TransactionsRepository {}

class _TestAssetLoader extends AssetLoader {
  const _TestAssetLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      const <String, dynamic>{
        'common': <String, dynamic>{'undo': 'Undo', 'close': 'Close'},
        'account_detail': <String, dynamic>{
          'title': 'Account',
          'all_time_subtitle': 'All time',
          'total_records': '{count} records',
          'sort_new_to_old': 'Newest',
          'adjust_action': 'Adjust',
        },
        'transactions': <String, dynamic>{
          'type_withdrawal': 'Expense',
          'detail_edit': 'Edit',
          'detail_duplicate': 'Duplicate',
          'detail_delete': 'Delete',
          'deleted_local': 'Deleted',
          'synced_badge': 'Synced',
        },
      };
}

void main() {
  late _MockGetAccountTransactions getAccountTransactions;
  late _MockTransactionsRepository transactionsRepository;

  final now = DateTime(2026, 12, 25, 10);
  const account = AccountEntity(
    id: 'acc-1',
    name: 'Checking',
    type: FireflyAccountTypes.asset,
    includeNetWorth: true,
    active: true,
    currencyCode: 'USD',
    currencySymbol: r'$',
    currentBalanceMinor: 50000,
    liveBalanceMinor: 50000,
  );
  final record = AccountTransactionRecord(
    localId: 'tx-1',
    type: TransactionTypes.withdrawal,
    date: now,
    amountMinor: 1500,
    currencyCode: 'USD',
    currencySymbol: r'$',
    currencyDecimalPlaces: 2,
    description: 'Lunch',
    sourceId: 'acc-1',
    sourceName: 'Checking',
    syncState: SyncStates.synced,
  );
  final txEntity = TransactionEntity(
    localId: 'tx-1',
    externalId: 'ext-1',
    type: TransactionTypes.withdrawal,
    date: now,
    amountMinor: 1500,
    currencyCode: 'USD',
    currencySymbol: r'$',
    description: 'Lunch',
    sourceId: 'acc-1',
    sourceName: 'Checking',
    syncState: SyncStates.synced,
    createdAt: now,
    updatedAt: now,
  );

  setUp(() async {
    await sl.reset();
    getAccountTransactions = _MockGetAccountTransactions();
    transactionsRepository = _MockTransactionsRepository();

    when(
      () => getAccountTransactions(
        accountId: any(named: 'accountId'),
        sortAscending: any(named: 'sortAscending'),
        limit: any(named: 'limit'),
        cursorDate: any(named: 'cursorDate'),
        cursorLocalId: any(named: 'cursorLocalId'),
      ),
    ).thenAnswer(
      (_) async => Right(
        AccountTransactionsPage(
          account: account,
          records: <AccountTransactionRecord>[record],
          totalCount: 1,
          hasMore: false,
        ),
      ),
    );
    when(() => transactionsRepository.getTransactionById('tx-1'))
        .thenAnswer((_) async => Right(txEntity));
    when(() => transactionsRepository.deleteTransaction('tx-1'))
        .thenAnswer((_) async => const Right(unit));
    when(() => transactionsRepository.restoreTransaction('tx-1'))
        .thenAnswer((_) async => const Right(unit));

    sl.registerLazySingleton<TransactionsRepository>(
      () => transactionsRepository,
    );
    sl.registerFactory<AccountDetailsBloc>(
      () => AccountDetailsBloc(getAccountTransactions, transactionsRepository),
    );
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('row tap opens RecordDetailSheet and delete offers Undo restore',
      (tester) async {
    tester.view.physicalSize = const Size(412, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const <Locale>[Locale('en', 'US')],
        path: 'assets/translations',
        saveLocale: false,
        startLocale: const Locale('en', 'US'),
        assetLoader: const _TestAssetLoader(),
        child: Builder(
          builder: (context) => PrivacyPreferencesScope(
            hideBalances: true,
            onChanged: (_) {},
            child: MaterialApp(
              theme: AppTheme.light,
              locale: context.locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              home: const AccountDetailsScreen(accountId: 'acc-1'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lunch'));
    await tester.pumpAndSettle();

    verify(() => transactionsRepository.getTransactionById('tx-1')).called(1);
    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Duplicate'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.textContaining('15.00'), findsNothing);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    verify(() => transactionsRepository.deleteTransaction('tx-1')).called(1);
    expect(find.text('Deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    verify(() => transactionsRepository.restoreTransaction('tx-1')).called(1);
  });
}
