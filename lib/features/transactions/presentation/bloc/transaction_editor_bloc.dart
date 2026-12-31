import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/calc_expression.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransactionEditorBloc
    extends Bloc<TransactionEditorEvent, TransactionEditorState> {
  TransactionEditorBloc(this._transactionsRepository)
      : super(const TransactionEditorState()) {
    on<TransactionEditorBudgetsRequested>(_onBudgetsRequested);
    on<TransactionEditorTagsRequested>(_onTagsRequested);
    on<TransactionEditorInitialized>(_onInitialized);
    on<TransactionEditorTypeChanged>(_onTypeChanged);
    on<TransactionEditorDateChanged>(_onDateChanged);
    on<TransactionEditorAccountSelected>(_onAccountSelected);
    on<TransactionEditorCategorySelected>(_onCategorySelected);
    on<TransactionEditorBudgetSelected>(_onBudgetSelected);
    on<TransactionEditorPiggyBankSelected>(_onPiggyBankSelected);
    on<TransactionEditorForeignCurrencyChanged>(_onForeignCurrencyChanged);
    on<TransactionEditorCounterpartyChanged>(_onCounterpartyChanged);
    on<TransactionEditorPendingAttachmentAdded>(_onPendingAttachmentAdded);
    on<TransactionEditorPendingAttachmentRemoved>(_onPendingAttachmentRemoved);
    on<TransactionEditorDescriptionChanged>(_onDescriptionChanged);
    on<TransactionEditorNotesChanged>(_onNotesChanged);
    on<TransactionEditorSplitAdded>(_onSplitAdded);
    on<TransactionEditorSplitGroupRequested>(_onSplitGroupRequested);
    on<TransactionEditorSplitRemoved>(_onSplitRemoved);
    on<TransactionEditorSplitAmountChanged>(_onSplitAmountChanged);
    on<TransactionEditorSplitCategorySelected>(_onSplitCategorySelected);
    on<TransactionEditorSplitBudgetSelected>(_onSplitBudgetSelected);
    on<TransactionEditorSplitNotesChanged>(_onSplitNotesChanged);
    on<TransactionEditorReconciledChanged>(_onReconciledChanged);
    on<TransactionEditorTagAdded>(_onTagAdded);
    on<TransactionEditorTagRemoved>(_onTagRemoved);
    on<TransactionEditorDigitPressed>(_onDigitPressed);
    on<TransactionEditorOperatorPressed>(_onOperatorPressed);
    on<TransactionEditorDecimalPressed>(_onDecimalPressed);
    on<TransactionEditorBackspacePressed>(_onBackspacePressed);
    on<TransactionEditorExpressionCleared>(_onExpressionCleared);
    on<TransactionEditorEqualsPressed>(_onEqualsPressed);
    on<TransactionEditorSubmitRequested>(_onSubmitRequested);
    on<TransactionEditorEffectCleared>(_onEffectCleared);
  }

  static const Set<String> _operators = <String>{'+', '-', '×', '÷'};
  static final RegExp _operatorSplit = RegExp(r'[+\-×÷]');
  static const String amountInvalidKey = 'transactions.amount_invalid';
  static const String amountTooLargeKey = 'transactions.amount_too_large';
  static const String accountRequiredKey = 'transactions.account_required';
  static const String sameAccountErrorKey = 'transactions.same_account_error';
  static const String transferIncompatibleAccountsKey =
      'transactions.transfer_incompatible_accounts';
  static const String transferForeignCurrencyRequiredKey =
      'transactions.transfer_foreign_currency_required';

  EditorAccountOption? _findAccount(String? id) {
    if (id == null) return null;
    final accounts = state.defaults?.accounts ?? const <EditorAccountOption>[];
    return accounts.where((a) => a.id == id).firstOrNull;
  }

  final TransactionsRepository _transactionsRepository;
  int _nextSplitSeq = 0;

  Future<void> _onBudgetsRequested(
    TransactionEditorBudgetsRequested event,
    Emitter<TransactionEditorState> emit,
  ) async {
    final result = await _transactionsRepository.getBudgets();
    final budgets = result.fold(
      (_) => const <EditorBudgetOption>[],
      (items) => items,
    );
    emit(state.copyWith(budgets: budgets, budgetsLoaded: true));
  }

  Future<void> _onTagsRequested(
    TransactionEditorTagsRequested event,
    Emitter<TransactionEditorState> emit,
  ) async {
    final result = await _transactionsRepository.getTags();
    final tags = result.fold(
      (_) => const <String>[],
      (items) => items,
    );
    emit(state.copyWith(availableTags: tags));
  }

  void _onInitialized(
    TransactionEditorInitialized event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.initialized) return;

    final existing = event.existing;
    final defaults = event.defaults;

    String type;
    DateTime date;
    String currencyCode;
    String currencySymbol;
    int decimalPlaces;
    String? sourceId;
    String? destinationId;
    String? categoryId;
    String? budgetId;
    String? budgetName;
    String? piggyBankId;
    String? piggyBankName;
    int? foreignAmountMinor;
    String? foreignCurrencyCode;
    String? foreignCurrencySymbol;
    int? foreignCurrencyDecimalPlaces;
    String? counterpartyName;
    String expression;
    String description;
    String notes;
    String initialNotesTrimmed;
    bool reconciled;
    List<String> tags;

    if (existing != null) {
      type = TransactionTypes.userEditable.contains(existing.type)
          ? existing.type
          : TransactionTypes.withdrawal;
      date = event.isDuplicate ? DateTime.now() : existing.date;
      currencyCode = existing.currencyCode;
      currencySymbol = existing.currencySymbol;
      decimalPlaces = existing.currencyDecimalPlaces;
      sourceId = existing.sourceId;
      destinationId = existing.destinationId;
      categoryId = existing.categoryId;
      final keepBudget = type == TransactionTypes.withdrawal;
      budgetId = keepBudget ? existing.budgetId : null;
      budgetName = keepBudget ? existing.budgetName : null;
      piggyBankId = type == TransactionTypes.transfer ? existing.piggyBankId : null;
      piggyBankName = type == TransactionTypes.transfer ? existing.piggyBankName : null;
      foreignAmountMinor = existing.foreignAmountMinor;
      foreignCurrencyCode = existing.foreignCurrencyCode;
      foreignCurrencySymbol = existing.foreignCurrencySymbol;
      foreignCurrencyDecimalPlaces = existing.foreignCurrencyDecimalPlaces;
      counterpartyName = type == TransactionTypes.withdrawal
          ? existing.destinationName
          : type == TransactionTypes.deposit
              ? existing.sourceName
              : null;
      expression = MoneyUtils.toApiDecimalString(
        existing.amountMinor.abs(),
        decimalPlaces: existing.currencyDecimalPlaces,
      );
      description = existing.description;
      notes = existing.notes ?? '';
      initialNotesTrimmed = notes.trim();
      reconciled = existing.reconciled;
      tags = List<String>.unmodifiable(existing.tags);
    } else {
      type = defaults?.lastType ?? TransactionTypes.withdrawal;
      date = DateTime.now();
      currencyCode =
          defaults?.currencyCode ?? AppConstants.fallbackCurrencyCode;
      currencySymbol =
          defaults?.currencySymbol ?? AppConstants.fallbackCurrencySymbol;
      decimalPlaces =
          defaults?.currencyDecimalPlaces ?? AppConstants.defaultDecimalPlaces;
      sourceId = defaults?.lastSourceId;
      destinationId = defaults?.lastDestinationId;
      categoryId = defaults?.lastCategoryId;
      budgetId = null;
      budgetName = null;
      piggyBankId = null;
      piggyBankName = null;
      foreignAmountMinor = null;
      foreignCurrencyCode = null;
      foreignCurrencySymbol = null;
      foreignCurrencyDecimalPlaces = null;
      counterpartyName = null;
      expression = '';
      description = '';
      notes = '';
      initialNotesTrimmed = '';
      reconciled = false;
      tags = const <String>[];
    }

    final validAccountIds =
        (defaults?.accounts ?? const <EditorAccountOption>[])
            .map((a) => a.id)
            .toSet();
    if (sourceId != null && !validAccountIds.contains(sourceId)) {
      sourceId = null;
    }
    if (destinationId != null && !validAccountIds.contains(destinationId)) {
      destinationId = null;
    }

    final validCategoryIds =
        (defaults?.categories ?? const <EditorCategoryOption>[])
            .map((c) => c.id)
            .toSet();
    if (categoryId != null && !validCategoryIds.contains(categoryId)) {
      categoryId = null;
    }

    emit(
      state.copyWith(
        initialized: true,
        isEditing: event.isEditing,
        isDuplicate: event.isDuplicate,
        isReadOnlySplit: event.isReadOnlySplit,
        type: type,
        date: date,
        currencyCode: currencyCode,
        currencySymbol: currencySymbol,
        decimalPlaces: decimalPlaces,
        sourceAccountId: sourceId,
        destinationAccountId: destinationId,
        categoryId: categoryId,
        budgetId: budgetId,
        budgetName: budgetName,
        piggyBankId: piggyBankId,
        piggyBankName: piggyBankName,
        foreignAmountMinor: foreignAmountMinor,
        foreignCurrencyCode: foreignCurrencyCode,
        foreignCurrencySymbol: foreignCurrencySymbol,
        foreignCurrencyDecimalPlaces: foreignCurrencyDecimalPlaces,
        counterpartyName: counterpartyName,
        calculatorExpression: expression,
        description: description,
        notes: notes,
        initialNotesTrimmed: initialNotesTrimmed,
        reconciled: reconciled,
        tags: tags,
        amountError: null,
        defaults: defaults,
        existing: existing,
      ),
    );

    if (event.isEditing &&
        !event.isDuplicate &&
        !event.isReadOnlySplit &&
        existing != null &&
        existing.splitCount > 1 &&
        existing.type == TransactionTypes.withdrawal &&
        (existing.remoteId?.isNotEmpty ?? false)) {
      add(
        TransactionEditorSplitGroupRequested(
          remoteId: existing.remoteId!,
          primaryLocalId: existing.localId,
        ),
      );
    }
  }

  void _onTypeChanged(
    TransactionEditorTypeChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit || state.isReconciledLocked) return;
    final isWithdrawal = event.type == TransactionTypes.withdrawal;
    final isDeposit = event.type == TransactionTypes.deposit;
    final isTransfer = event.type == TransactionTypes.transfer;
    final isReconciliation = event.type == TransactionTypes.reconciliation;
    final primaryAccount = _findAccount(
      isDeposit ? state.destinationAccountId : state.sourceAccountId,
    );
    emit(
      state.copyWith(
        type: event.type,
        currencyCode: primaryAccount?.currencyCode ?? state.currencyCode,
        currencySymbol: primaryAccount?.currencySymbol ?? state.currencySymbol,
        decimalPlaces:
            primaryAccount?.currencyDecimalPlaces ?? state.decimalPlaces,
        categoryId: isReconciliation ? null : state.categoryId,
        budgetId: isWithdrawal ? state.budgetId : null,
        budgetName: isWithdrawal ? state.budgetName : null,
        piggyBankId: isTransfer ? state.piggyBankId : null,
        piggyBankName: isTransfer ? state.piggyBankName : null,
        counterpartyName: (isTransfer || isReconciliation)
            ? null
            : state.counterpartyName,
        splitLines: isWithdrawal ? state.splitLines : const <EditorSplitLine>[],
      ),
    );
  }

  void _onDateChanged(
    TransactionEditorDateChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    emit(state.copyWith(date: event.date));
  }

  void _onAccountSelected(
    TransactionEditorAccountSelected event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit || state.isReconciledLocked) return;
    final isPrimary = event.isSource ? !state.isDeposit : state.isDeposit;
    final selected = isPrimary ? _findAccount(event.accountId) : null;
    emit(
      state.copyWith(
        sourceAccountId:
            event.isSource ? event.accountId : state.sourceAccountId,
        destinationAccountId:
            event.isSource ? state.destinationAccountId : event.accountId,
        currencyCode: selected?.currencyCode ?? state.currencyCode,
        currencySymbol: selected?.currencySymbol ?? state.currencySymbol,
        decimalPlaces: selected?.currencyDecimalPlaces ?? state.decimalPlaces,
      ),
    );
  }

  void _onCategorySelected(
    TransactionEditorCategorySelected event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit) return;
    emit(state.copyWith(categoryId: event.categoryId));
  }

  void _onBudgetSelected(
    TransactionEditorBudgetSelected event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit) return;
    emit(
      state.copyWith(
        budgetId: event.budgetId,
        budgetName: event.budgetName,
      ),
    );
  }

  void _onPiggyBankSelected(
    TransactionEditorPiggyBankSelected event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit) return;
    emit(
      state.copyWith(
        piggyBankId: event.piggyBankId,
        piggyBankName: event.piggyBankName,
      ),
    );
  }

  void _onForeignCurrencyChanged(
    TransactionEditorForeignCurrencyChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit || state.isReconciledLocked) return;
    emit(
      state.copyWith(
        foreignAmountMinor: event.amountMinor,
        foreignCurrencyCode: event.currencyCode,
        foreignCurrencySymbol: event.currencySymbol,
        foreignCurrencyDecimalPlaces: event.decimalPlaces,
      ),
    );
  }

  void _onCounterpartyChanged(
    TransactionEditorCounterpartyChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit || state.isReconciledLocked) return;
    final trimmed = event.name?.trim();
    emit(
      state.copyWith(
        counterpartyName:
            (trimmed == null || trimmed.isEmpty) ? null : trimmed,
      ),
    );
  }

  void _onPendingAttachmentAdded(
    TransactionEditorPendingAttachmentAdded event,
    Emitter<TransactionEditorState> emit,
  ) {
    final next = List<({String sourceFilePath, String filename})>.from(
      state.pendingAttachments,
    )..add((sourceFilePath: event.sourceFilePath, filename: event.filename));
    emit(state.copyWith(pendingAttachments: next));
  }

  void _onPendingAttachmentRemoved(
    TransactionEditorPendingAttachmentRemoved event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (event.index < 0 || event.index >= state.pendingAttachments.length) {
      return;
    }
    final next = List<({String sourceFilePath, String filename})>.from(
      state.pendingAttachments,
    )..removeAt(event.index);
    emit(state.copyWith(pendingAttachments: next));
  }

  Future<void> _onDescriptionChanged(
    TransactionEditorDescriptionChanged event,
    Emitter<TransactionEditorState> emit,
  ) async {
    if (state.isReadOnlySplit) return;
    emit(state.copyWith(description: event.description));
    final q = event.description.trim();
    if (state.isEditing ||
        state.smartDefaultsApplied ||
        q.length < 3 ||
        state.isReconciliation) {
      return;
    }
    final res = await _transactionsRepository.getTransactions(
      filter: TransactionFilter(query: q, type: state.type, limit: 1),
    );
    final match = res.fold(
      (_) => null,
      (rows) => rows.isNotEmpty ? rows.first : null,
    );
    if (match == null || state.description.trim() != q || state.isEditing) {
      return;
    }
    emit(
      state.copyWith(
        smartDefaultsApplied: true,
        sourceAccountId: state.sourceAccountId ?? match.sourceId,
        destinationAccountId: state.destinationAccountId ?? match.destinationId,
        categoryId: state.categoryId ?? match.categoryId,
        budgetId:
            state.isWithdrawal ? (state.budgetId ?? match.budgetId) : null,
        budgetName:
            state.isWithdrawal ? (state.budgetName ?? match.budgetName) : null,
      ),
    );
  }

  void _onNotesChanged(
    TransactionEditorNotesChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    emit(state.copyWith(notes: event.notes));
  }

  void _onSplitAdded(
    TransactionEditorSplitAdded event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (!state.canAddSplit) return;
    final id = 'split-${++_nextSplitSeq}';
    emit(
      state.copyWith(
        splitLines: List<EditorSplitLine>.unmodifiable(<EditorSplitLine>[
          ...state.splitLines,
          EditorSplitLine(id: id),
        ]),
      ),
    );
  }

  void _onSplitRemoved(
    TransactionEditorSplitRemoved event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (!state.canAddSplit) return;
    emit(
      state.copyWith(
        splitLines: List<EditorSplitLine>.unmodifiable(
          state.splitLines.where((line) => line.id != event.splitId),
        ),
      ),
    );
  }

  Future<void> _onSplitGroupRequested(
    TransactionEditorSplitGroupRequested event,
    Emitter<TransactionEditorState> emit,
  ) async {
    final result =
        await _transactionsRepository.getSplitGroupByRemoteId(event.remoteId);
    result.fold(
      (_) {},
      (rows) {
        final siblings = rows
            .where((tx) => tx.localId != event.primaryLocalId)
            .map(
              (tx) => EditorSplitLine(
                id: 'split_${++_nextSplitSeq}',
                localId: tx.localId,
                amountExpression: MoneyUtils.toApiDecimalString(
                  tx.amountMinor.abs(),
                  decimalPlaces: tx.currencyDecimalPlaces,
                ),
                categoryId: tx.categoryId,
                categoryName: tx.categoryName,
                budgetId: tx.budgetId,
                budgetName: tx.budgetName,
                notes: tx.notes ?? '',
              ),
            )
            .toList();
        if (siblings.isEmpty) return;
        emit(
          state.copyWith(
            splitLines: List<EditorSplitLine>.unmodifiable(siblings),
          ),
        );
      },
    );
  }

  void _onSplitAmountChanged(
    TransactionEditorSplitAmountChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReconciledLocked) return;
    _updateSplitLine(
      emit,
      event.splitId,
      (line) => line.copyWith(amountExpression: event.amountExpression),
    );
  }

  void _onSplitCategorySelected(
    TransactionEditorSplitCategorySelected event,
    Emitter<TransactionEditorState> emit,
  ) {
    _updateSplitLine(
      emit,
      event.splitId,
      (line) => line.copyWith(
        categoryId: event.categoryId,
        categoryName: event.categoryName,
      ),
    );
  }

  void _onSplitBudgetSelected(
    TransactionEditorSplitBudgetSelected event,
    Emitter<TransactionEditorState> emit,
  ) {
    _updateSplitLine(
      emit,
      event.splitId,
      (line) => line.copyWith(
        budgetId: event.budgetId,
        budgetName: event.budgetName,
      ),
    );
  }

  void _onSplitNotesChanged(
    TransactionEditorSplitNotesChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    _updateSplitLine(
      emit,
      event.splitId,
      (line) => line.copyWith(notes: event.notes),
    );
  }

  void _updateSplitLine(
    Emitter<TransactionEditorState> emit,
    String splitId,
    EditorSplitLine Function(EditorSplitLine line) update,
  ) {
    if (!state.canAddSplit) return;
    var changed = false;
    final next = state.splitLines.map((line) {
      if (line.id != splitId) return line;
      changed = true;
      return update(line);
    }).toList();
    if (!changed) return;
    emit(
      state.copyWith(
        splitLines: List<EditorSplitLine>.unmodifiable(next),
        amountError: null,
      ),
    );
  }

  void _onReconciledChanged(
    TransactionEditorReconciledChanged event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit) return;
    emit(state.copyWith(reconciled: event.reconciled));
  }

  void _onTagAdded(
    TransactionEditorTagAdded event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit) return;
    final trimmed = event.tag.trim();
    if (trimmed.isEmpty) return;
    final exists = state.tags.any(
      (t) => t.toLowerCase() == trimmed.toLowerCase(),
    );
    if (exists) return;
    emit(state.copyWith(tags: List<String>.unmodifiable(<String>[...state.tags, trimmed])));
  }

  void _onTagRemoved(
    TransactionEditorTagRemoved event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit) return;
    emit(
      state.copyWith(
        tags: List<String>.unmodifiable(
          state.tags.where((t) => t != event.tag),
        ),
      ),
    );
  }

  void _onDigitPressed(
    TransactionEditorDigitPressed event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit || state.isReconciledLocked) return;
    final expr = state.calculatorExpression;
    emit(
      state.copyWith(
        calculatorExpression: expr == '0' ? event.digit : '$expr${event.digit}',
        amountError: null,
      ),
    );
  }

  void _onOperatorPressed(
    TransactionEditorOperatorPressed event,
    Emitter<TransactionEditorState> emit,
  ) {
    final expr = state.calculatorExpression;
    if (state.isReadOnlySplit || state.isReconciledLocked || expr.isEmpty) {
      return;
    }
    final lastChar = expr[expr.length - 1];
    final next = _operators.contains(lastChar)
        ? '${expr.substring(0, expr.length - 1)}${event.operatorSymbol}'
        : '$expr${event.operatorSymbol}';
    emit(
      state.copyWith(
        calculatorExpression: next,
        amountError: null,
      ),
    );
  }

  void _onDecimalPressed(
    TransactionEditorDecimalPressed event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit || state.isReconciledLocked) return;
    final expr = state.calculatorExpression;
    final currentSegment = expr.split(_operatorSplit).last;
    if (currentSegment.contains('.')) return;
    emit(
      state.copyWith(
        calculatorExpression: currentSegment.isEmpty ? '${expr}0.' : '$expr.',
        amountError: null,
      ),
    );
  }

  void _onBackspacePressed(
    TransactionEditorBackspacePressed event,
    Emitter<TransactionEditorState> emit,
  ) {
    final expr = state.calculatorExpression;
    if (state.isReadOnlySplit || state.isReconciledLocked || expr.isEmpty) {
      return;
    }
    emit(
      state.copyWith(
        calculatorExpression: expr.substring(0, expr.length - 1),
        amountError: null,
      ),
    );
  }

  void _onExpressionCleared(
    TransactionEditorExpressionCleared event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.isReadOnlySplit ||
        state.isReconciledLocked ||
        state.calculatorExpression.isEmpty) {
      return;
    }
    emit(
      state.copyWith(
        calculatorExpression: '',
        amountError: null,
      ),
    );
  }

  void _onEqualsPressed(
    TransactionEditorEqualsPressed event,
    Emitter<TransactionEditorState> emit,
  ) {
    final expr = state.calculatorExpression;
    if (state.isReadOnlySplit ||
        state.isReconciledLocked ||
        !CalcExpression.hasOperator(expr)) {
      return;
    }
    final evaluated = CalcExpression.evaluateToDecimalString(
      expr,
      decimalPlaces: state.decimalPlaces,
    );
    if (evaluated != null) {
      emit(
        state.copyWith(
          calculatorExpression: evaluated,
          amountError: null,
        ),
      );
    } else {
      emit(state.copyWith(amountError: amountInvalidKey));
    }
  }

  Future<void> _onSubmitRequested(
    TransactionEditorSubmitRequested event,
    Emitter<TransactionEditorState> emit,
  ) async {
    if (state.isReadOnlySplit || state.isSubmittingSplits) return;

    final amountMinor = state.resolveAmountMinor();
    if (amountMinor == null || amountMinor <= 0) {
      emit(state.copyWith(amountError: amountInvalidKey));
      return;
    }
    if (!FireflyTextUtils.isAmountWithinLimit(
      amountMinor,
      decimalPlaces: state.decimalPlaces,
    )) {
      emit(state.copyWith(amountError: amountTooLargeKey));
      return;
    }

    final categories =
        state.defaults?.categories ?? const <EditorCategoryOption>[];

    final source = _findAccount(state.sourceAccountId);
    final dest = _findAccount(state.destinationAccountId);

    if (state.isTransfer) {
      if (source == null || dest == null) {
        emit(
          state.copyWith(
            effect: const TransactionEditorValidationFailed(
              'transactions.transfer_endpoints_required',
            ),
          ),
        );
        return;
      }
      if (source.id == dest.id) {
        emit(
          state.copyWith(
            effect: const TransactionEditorValidationFailed(sameAccountErrorKey),
          ),
        );
        return;
      }
      if (!FireflyAccountTypes.canTransferBetween(source.type, dest.type)) {
        emit(
          state.copyWith(
            effect: const TransactionEditorValidationFailed(
              transferIncompatibleAccountsKey,
            ),
          ),
        );
        return;
      }
      if (source.currencyCode != dest.currencyCode &&
          (!state.hasForeignCurrency ||
              state.foreignCurrencyCode != dest.currencyCode)) {
        emit(
          state.copyWith(
            effect: const TransactionEditorValidationFailed(
              transferForeignCurrencyRequiredKey,
            ),
          ),
        );
        return;
      }
    } else if (state.isDeposit) {
      if (dest == null) {
        emit(
          state.copyWith(
            effect: const TransactionEditorValidationFailed(accountRequiredKey),
          ),
        );
        return;
      }
    } else if (source == null) {
      emit(
        state.copyWith(
          effect: const TransactionEditorValidationFailed(accountRequiredKey),
        ),
      );
      return;
    }

    final category =
        categories.where((c) => c.id == state.categoryId).firstOrNull;
    final budget =
        state.budgets.where((b) => b.id == state.budgetId).firstOrNull;

    final clampedNotes = FireflyTextUtils.clampNotes(state.notes);
    final description = state.isReconciliation &&
            state.description.trim().isEmpty &&
            clampedNotes.isEmpty
        ? FireflyTextUtils.clampDescription(
            '${source?.name ?? 'Account'} reconciliation (${state.currencyCode})',
          )
        : _resolveDescription(
            category: category,
            trimmedNotes: clampedNotes,
            fallbackDescription: event.fallbackDescription,
          );

    final rawCounterparty = state.counterpartyName?.trim();
    final clampedCounterparty =
        (rawCounterparty == null || rawCounterparty.isEmpty)
            ? null
            : FireflyTextUtils.clampShortName(rawCounterparty);
    final hasCounterparty =
        clampedCounterparty != null && clampedCounterparty.isNotEmpty;
    final clampedTags = FireflyTextUtils.clampTags(state.tags);
    final draft = TransactionDraft(
      type: state.type,
      date: state.date ?? DateTime.now(),
      amountMinor: amountMinor.abs(),
      foreignAmountMinor: state.hasForeignCurrency
          ? state.foreignAmountMinor!.abs()
          : null,
      currencyCode: state.currencyCode,
      currencySymbol: state.currencySymbol,
      currencyDecimalPlaces: state.decimalPlaces,
      foreignCurrencyCode: state.hasForeignCurrency
          ? state.foreignCurrencyCode
          : null,
      foreignCurrencySymbol: state.hasForeignCurrency
          ? state.foreignCurrencySymbol
          : null,
      foreignCurrencyDecimalPlaces: state.hasForeignCurrency
          ? state.foreignCurrencyDecimalPlaces
          : null,
      sourceId: state.isDeposit && hasCounterparty ? null : source?.id,
      sourceName:
          state.isDeposit && hasCounterparty ? clampedCounterparty : source?.name,
      sourceType: state.isDeposit && hasCounterparty
          ? FireflyAccountTypes.revenue
          : source?.type,
      destinationId: state.isReconciliation
          ? null
          : (state.isWithdrawal && hasCounterparty ? null : dest?.id),
      destinationName: state.isReconciliation
          ? null
          : (state.isWithdrawal && hasCounterparty
              ? clampedCounterparty
              : dest?.name),
      destinationType: state.isReconciliation
          ? null
          : (state.isWithdrawal && hasCounterparty
              ? FireflyAccountTypes.expense
              : dest?.type),
      categoryId: (state.isTransfer || state.isReconciliation) ? null : category?.id,
      categoryName: (state.isTransfer || state.isReconciliation) ? null : category?.name,
      budgetId: state.isWithdrawal ? state.budgetId : null,
      budgetName: state.isWithdrawal
          ? (budget?.name ??
              (state.budgetId != null ? state.budgetName : null))
          : null,
      piggyBankId: state.isTransfer ? state.piggyBankId : null,
      piggyBankName: state.isTransfer ? state.piggyBankName : null,
      description: description,
      notes: clampedNotes.isEmpty ? null : clampedNotes,
      tags: clampedTags,
      reconciled: state.reconciled || state.isReconciliation,
    );

    final isMultiSplitEdit = state.isEditing &&
        !state.isDuplicate &&
        state.existing != null &&
        (state.existing!.remoteId?.isNotEmpty ?? false) &&
        state.isWithdrawal &&
        (state.existing!.splitCount > 1 || state.splitLines.isNotEmpty);

    if ((state.canAddSplit && state.splitLines.isNotEmpty) || isMultiSplitEdit) {
      final splitEntries = <({String? localId, TransactionDraft draft})>[
        (localId: isMultiSplitEdit ? state.existing!.localId : null, draft: draft),
      ];
      for (final line in state.splitLines) {
        final lineAmount =
            line.resolveAmountMinor(decimalPlaces: state.decimalPlaces);
        if (lineAmount == null || lineAmount <= 0) {
          emit(state.copyWith(amountError: amountInvalidKey));
          return;
        }
        if (!FireflyTextUtils.isAmountWithinLimit(
          lineAmount,
          decimalPlaces: state.decimalPlaces,
        )) {
          emit(state.copyWith(amountError: amountTooLargeKey));
          return;
        }
        final lineCategory =
            categories.where((c) => c.id == line.categoryId).firstOrNull;
        final lineBudget =
            state.budgets.where((b) => b.id == line.budgetId).firstOrNull;
        final lineNotes = FireflyTextUtils.clampNotes(line.notes);
        splitEntries.add(
          (
            localId: isMultiSplitEdit ? line.localId : null,
            draft: TransactionDraft(
              type: TransactionTypes.withdrawal,
              date: draft.date,
              amountMinor: lineAmount.abs(),
              currencyCode: state.currencyCode,
              currencySymbol: state.currencySymbol,
              currencyDecimalPlaces: state.decimalPlaces,
              sourceId: source?.id,
              sourceName: source?.name,
              sourceType: source?.type,
              destinationId: draft.destinationId,
              destinationName: draft.destinationName,
              destinationType: draft.destinationType,
              categoryId: lineCategory?.id ?? line.categoryId,
              categoryName: lineCategory?.name ?? line.categoryName,
              budgetId: line.budgetId,
              budgetName: lineBudget?.name ??
                  (line.budgetId != null ? line.budgetName : null),
              description: description,
              notes: lineNotes.isEmpty ? null : lineNotes,
              tags: clampedTags,
              reconciled: state.reconciled,
            ),
          ),
        );
      }

      emit(
        state.copyWith(
          amountError: null,
          description: description,
          isSubmittingSplits: true,
        ),
      );
      final result = isMultiSplitEdit
          ? await _transactionsRepository.updateSplitWithdrawal(
              remoteId: state.existing!.remoteId!,
              lines: splitEntries,
            )
          : await _transactionsRepository.createSplitWithdrawal(
              splitEntries.map((e) => e.draft).toList(),
            );
      result.fold(
        (error) => emit(
          state.copyWith(
            isSubmittingSplits: false,
            effect: TransactionEditorSplitSaveFailed(error.displayMessage),
          ),
        ),
        (saved) {
          final primaryId = saved.isNotEmpty
              ? ((saved.first.transactionJournalId?.isNotEmpty ?? false)
                  ? saved.first.transactionJournalId!
                  : saved.first.localId)
              : '';
          emit(
            state.copyWith(
              isSubmittingSplits: false,
              effect: TransactionEditorSplitSaved(primaryId),
            ),
          );
        },
      );
      return;
    }

    emit(
      state.copyWith(
        amountError: null,
        description: description,
        effect: TransactionEditorSubmitReady(draft),
      ),
    );
  }

  void _onEffectCleared(
    TransactionEditorEffectCleared event,
    Emitter<TransactionEditorState> emit,
  ) {
    if (state.effect != null) {
      emit(state.copyWith(effect: null));
    }
  }

  String _resolveDescription({
    required EditorCategoryOption? category,
    required String trimmedNotes,
    required String fallbackDescription,
  }) {
    if (state.isEditing &&
        !state.isDuplicate &&
        state.existing != null &&
        state.description == state.existing!.description) {
      return FireflyTextUtils.clampDescription(state.existing!.description);
    }

    final explicitDescription = state.description.trim();
    if (explicitDescription.isNotEmpty) {
      return FireflyTextUtils.clampDescription(explicitDescription);
    }

    if (trimmedNotes.isNotEmpty) {
      final derived = FireflyTextUtils.deriveDescriptionFromNotes(trimmedNotes);
      if (derived.isNotEmpty) {
        return derived;
      }
    }

    if (!state.isTransfer && !state.isReconciliation && category != null) {
      return FireflyTextUtils.clampDescription(category.name);
    }

    return FireflyTextUtils.clampDescription(fallbackDescription);
  }
}
