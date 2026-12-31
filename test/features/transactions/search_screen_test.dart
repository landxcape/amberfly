import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_bloc.dart';
import 'package:amberfly/features/transactions/presentation/screens/search_screen.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetTransactions extends Mock implements GetTransactionsUseCase {}

class _MockDeleteTransaction extends Mock implements DeleteTransactionUseCase {}

class _MockRestoreTransaction extends Mock
    implements RestoreTransactionUseCase {}

class _MockTransactionsRepository extends Mock
    implements TransactionsRepository {}

class _TestAssetLoader extends AssetLoader {
  const _TestAssetLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      const <String, dynamic>{
        'common': <String, dynamic>{'apply': 'Apply', 'cancel': 'Cancel'},
        'transactions': <String, dynamic>{
          'detail_edit': 'Edit',
          'detail_duplicate': 'Duplicate',
          'detail_delete': 'Delete',
          'filter_by_tag': 'Filter by tag',
          'tags_label': 'Tags',
          'type_withdrawal': 'Expense',
          'type_deposit': 'Income',
          'type_transfer': 'Transfer',
          'pending_only': 'Pending',
          'search_title': 'Search',
          'search_matches': '{count} matches',
          'synced_badge': 'Synced',
          'suggested_tags': 'Suggested tags',
          'tag_hint': 'Tag',
        },
      };
}

void main() {
  late _MockGetTransactions getTransactions;
  late _MockDeleteTransaction deleteTransaction;
  late _MockRestoreTransaction restoreTransaction;
  late _MockTransactionsRepository transactionsRepository;

  final now = DateTime(2026, 12, 25, 10);
  final sampleTx = TransactionEntity(
    localId: 'tx-1',
    externalId: 'ext-1',
    type: TransactionTypes.withdrawal,
    date: now,
    amountMinor: 12345,
    currencyCode: 'USD',
    currencySymbol: r'$',
    description: 'Coffee',
    syncState: SyncStates.synced,
    createdAt: now,
    updatedAt: now,
  );

  setUpAll(() {
    registerFallbackValue(const TransactionFilter());
  });

  setUp(() async {
    await sl.reset();
    getTransactions = _MockGetTransactions();
    deleteTransaction = _MockDeleteTransaction();
    restoreTransaction = _MockRestoreTransaction();
    transactionsRepository = _MockTransactionsRepository();

    when(() => transactionsRepository.getBudgets())
        .thenAnswer((_) async => const Right(<EditorBudgetOption>[]));
    when(() => transactionsRepository.getTags())
        .thenAnswer((_) async => const Right(<String>['travel', 'coffee']));
    when(() => getTransactions(filter: any(named: 'filter')))
        .thenAnswer((_) async => Right(<TransactionEntity>[sampleTx]));

    sl.registerFactory<SearchBloc>(
      () => SearchBloc(
        getTransactions,
        deleteTransaction,
        restoreTransaction,
        transactionsRepository: transactionsRepository,
      ),
    );
  });

  tearDown(() async {
    await sl.reset();
  });

  Widget wrap({required bool hideBalances, required Widget child}) {
    return EasyLocalization(
      supportedLocales: const <Locale>[Locale('en', 'US')],
      path: 'assets/translations',
      saveLocale: false,
      startLocale: const Locale('en', 'US'),
      assetLoader: const _TestAssetLoader(),
      child: Builder(
        builder: (context) => PrivacyPreferencesScope(
          hideBalances: hideBalances,
          onChanged: (_) {},
          child: MaterialApp(
            theme: AppTheme.light,
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: child,
          ),
        ),
      ),
    );
  }

  testWidgets('masks result and detail sheet amounts when hideBalances is true',
      (tester) async {
    await tester.pumpWidget(
      wrap(
        hideBalances: true,
        child: const SearchScreen(initialTag: 'coffee'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('••••••'), findsOneWidget);
    expect(find.textContaining('123.45'), findsNothing);

    await tester.tap(find.text('Coffee'));
    await tester.pumpAndSettle();

    expect(find.text('••••••'), findsNWidgets(2));
    expect(find.textContaining('123.45'), findsNothing);
  });

  testWidgets('tag filter dialog shows available tags and filter copy',
      (tester) async {
    await tester.pumpWidget(
      wrap(
        hideBalances: false,
        child: const SearchScreen(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tags'));
    await tester.pumpAndSettle();

    expect(find.text('Filter by tag'), findsOneWidget);
    expect(find.text('Apply'), findsOneWidget);
    expect(find.text('travel'), findsOneWidget);
  });
}
