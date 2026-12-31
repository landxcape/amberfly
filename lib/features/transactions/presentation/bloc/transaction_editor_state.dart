import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/utils/calc_expression.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:flutter/foundation.dart';

sealed class TransactionEditorEffect {
  const TransactionEditorEffect();
}

final class TransactionEditorSubmitReady extends TransactionEditorEffect {
  const TransactionEditorSubmitReady(this.draft);

  final TransactionDraft draft;

  @override
  bool operator ==(Object other) =>
      other is TransactionEditorSubmitReady && other.draft == draft;

  @override
  int get hashCode => Object.hash(runtimeType, draft);
}

final class TransactionEditorSplitSaved extends TransactionEditorEffect {
  const TransactionEditorSplitSaved(this.primaryAttachableId);

  final String primaryAttachableId;

  @override
  bool operator ==(Object other) =>
      other is TransactionEditorSplitSaved &&
      other.primaryAttachableId == primaryAttachableId;

  @override
  int get hashCode => Object.hash(runtimeType, primaryAttachableId);
}

final class TransactionEditorSplitSaveFailed extends TransactionEditorEffect {
  const TransactionEditorSplitSaveFailed(this.message);

  final String message;

  @override
  bool operator ==(Object other) =>
      other is TransactionEditorSplitSaveFailed && other.message == message;

  @override
  int get hashCode => Object.hash(runtimeType, message);
}

final class EditorSplitLine {
  const EditorSplitLine({
    required this.id,
    this.localId,
    this.amountExpression = '',
    this.categoryId,
    this.categoryName,
    this.budgetId,
    this.budgetName,
    this.notes = '',
  });

  final String id;
  final String? localId;
  final String amountExpression;
  final String? categoryId;
  final String? categoryName;
  final String? budgetId;
  final String? budgetName;
  final String notes;

  bool get hasBudgetId => budgetId != null && budgetId!.isNotEmpty;

  int? resolveAmountMinor({required int decimalPlaces}) {
    final trimmed = amountExpression.trim();
    if (trimmed.isEmpty) return null;
    if (CalcExpression.hasOperator(trimmed)) {
      return CalcExpression.evaluateToMinor(
        trimmed,
        decimalPlaces: decimalPlaces,
      );
    }
    return MoneyUtils.parseToMinor(
      trimmed,
      decimalPlaces: decimalPlaces,
    );
  }

  EditorSplitLine copyWith({
    Object? localId = _editorSentinel,
    String? amountExpression,
    Object? categoryId = _editorSentinel,
    Object? categoryName = _editorSentinel,
    Object? budgetId = _editorSentinel,
    Object? budgetName = _editorSentinel,
    String? notes,
  }) {
    return EditorSplitLine(
      id: id,
      localId: identical(localId, _editorSentinel)
          ? this.localId
          : localId as String?,
      amountExpression: amountExpression ?? this.amountExpression,
      categoryId: identical(categoryId, _editorSentinel)
          ? this.categoryId
          : categoryId as String?,
      categoryName: identical(categoryName, _editorSentinel)
          ? this.categoryName
          : categoryName as String?,
      budgetId: identical(budgetId, _editorSentinel)
          ? this.budgetId
          : budgetId as String?,
      budgetName: identical(budgetName, _editorSentinel)
          ? this.budgetName
          : budgetName as String?,
      notes: notes ?? this.notes,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EditorSplitLine &&
        other.id == id &&
        other.localId == localId &&
        other.amountExpression == amountExpression &&
        other.categoryId == categoryId &&
        other.categoryName == categoryName &&
        other.budgetId == budgetId &&
        other.budgetName == budgetName &&
        other.notes == notes;
  }

  @override
  int get hashCode => Object.hash(
        id,
        localId,
        amountExpression,
        categoryId,
        categoryName,
        budgetId,
        budgetName,
        notes,
      );
}

final class TransactionEditorValidationFailed extends TransactionEditorEffect {
  const TransactionEditorValidationFailed(this.messageKey);

  final String messageKey;

  @override
  bool operator ==(Object other) =>
      other is TransactionEditorValidationFailed &&
      other.messageKey == messageKey;

  @override
  int get hashCode => Object.hash(runtimeType, messageKey);
}

const Object _editorSentinel = Object();

final class TransactionEditorState {
  const TransactionEditorState({
    this.initialized = false,
    this.isEditing = false,
    this.isDuplicate = false,
    this.isReadOnlySplit = false,
    this.type = TransactionTypes.withdrawal,
    this.date,
    this.sourceAccountId,
    this.destinationAccountId,
    this.categoryId,
    this.budgetId,
    this.budgetName,
    this.piggyBankId,
    this.piggyBankName,
    this.foreignAmountMinor,
    this.foreignCurrencyCode,
    this.foreignCurrencySymbol,
    this.foreignCurrencyDecimalPlaces,
    this.counterpartyName,
    this.pendingAttachments = const <({String sourceFilePath, String filename})>[],
    this.smartDefaultsApplied = false,
    this.currencyCode = AppConstants.fallbackCurrencyCode,
    this.currencySymbol = AppConstants.fallbackCurrencySymbol,
    this.decimalPlaces = AppConstants.defaultDecimalPlaces,
    this.calculatorExpression = '',
    this.description = '',
    this.notes = '',
    this.initialNotesTrimmed = '',
    this.reconciled = false,
    this.tags = const <String>[],
    this.splitLines = const <EditorSplitLine>[],
    this.isSubmittingSplits = false,
    this.amountError,
    this.budgets = const <EditorBudgetOption>[],
    this.budgetsLoaded = false,
    this.availableTags = const <String>[],
    this.defaults,
    this.existing,
    this.effect,
  });

  final bool initialized;
  final bool isEditing;
  final bool isDuplicate;
  final bool isReadOnlySplit;
  final String type;
  final DateTime? date;
  final String? sourceAccountId;
  final String? destinationAccountId;
  final String? categoryId;
  final String? budgetId;
  final String? budgetName;
  final String? piggyBankId;
  final String? piggyBankName;
  final int? foreignAmountMinor;
  final String? foreignCurrencyCode;
  final String? foreignCurrencySymbol;
  final int? foreignCurrencyDecimalPlaces;
  final String? counterpartyName;
  final List<({String sourceFilePath, String filename})> pendingAttachments;
  final bool smartDefaultsApplied;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final String calculatorExpression;
  final String description;
  final String notes;
  final String initialNotesTrimmed;
  final bool reconciled;
  final List<String> tags;
  final List<EditorSplitLine> splitLines;
  final bool isSubmittingSplits;
  final String? amountError;
  final List<EditorBudgetOption> budgets;
  final bool budgetsLoaded;
  final List<String> availableTags;
  final EditorDefaults? defaults;
  final TransactionEntity? existing;
  final TransactionEditorEffect? effect;

  bool get isTransfer => type == TransactionTypes.transfer;
  bool get isDeposit => type == TransactionTypes.deposit;
  bool get isWithdrawal => type == TransactionTypes.withdrawal;
  bool get isReconciliation => type == TransactionTypes.reconciliation;
  bool get isReconciledLocked =>
      isEditing &&
      !isDuplicate &&
      (existing?.remoteId?.isNotEmpty ?? false) &&
      (existing?.reconciled ?? false) &&
      reconciled;
  bool get hasBudgetId => budgetId != null && budgetId!.isNotEmpty;
  bool get hasPiggyBank => piggyBankId != null && piggyBankId!.isNotEmpty;
  bool get hasForeignCurrency =>
      foreignAmountMinor != null &&
      foreignAmountMinor! > 0 &&
      foreignCurrencyCode != null &&
      foreignCurrencyCode!.isNotEmpty;
  bool get showPiggyBankPicker =>
      isTransfer &&
      ((defaults?.piggyBanks.isNotEmpty ?? false) || hasPiggyBank);
  bool get canAddSplit =>
      isWithdrawal &&
      !isReadOnlySplit &&
      (!isEditing || (existing?.remoteId?.isNotEmpty ?? false));
  bool get showBudgetPicker =>
      isWithdrawal && (budgets.isNotEmpty || hasBudgetId);
  bool get showBudgetRuleHint =>
      isWithdrawal &&
      !hasBudgetId &&
      (!isEditing || isDuplicate || existing?.syncState != SyncStates.synced);
  String get displayExpression =>
      calculatorExpression.isEmpty ? '0' : calculatorExpression;

  int? resolveAmountMinor() {
    if (calculatorExpression.isEmpty) return null;
    if (CalcExpression.hasOperator(calculatorExpression)) {
      return CalcExpression.evaluateToMinor(
        calculatorExpression,
        decimalPlaces: decimalPlaces,
      );
    }
    return MoneyUtils.parseToMinor(
      calculatorExpression,
      decimalPlaces: decimalPlaces,
    );
  }

  TransactionEditorState copyWith({
    bool? initialized,
    bool? isEditing,
    bool? isDuplicate,
    bool? isReadOnlySplit,
    String? type,
    Object? date = _editorSentinel,
    Object? sourceAccountId = _editorSentinel,
    Object? destinationAccountId = _editorSentinel,
    Object? categoryId = _editorSentinel,
    Object? budgetId = _editorSentinel,
    Object? budgetName = _editorSentinel,
    Object? piggyBankId = _editorSentinel,
    Object? piggyBankName = _editorSentinel,
    Object? foreignAmountMinor = _editorSentinel,
    Object? foreignCurrencyCode = _editorSentinel,
    Object? foreignCurrencySymbol = _editorSentinel,
    Object? foreignCurrencyDecimalPlaces = _editorSentinel,
    Object? counterpartyName = _editorSentinel,
    List<({String sourceFilePath, String filename})>? pendingAttachments,
    bool? smartDefaultsApplied,
    String? currencyCode,
    String? currencySymbol,
    int? decimalPlaces,
    String? calculatorExpression,
    String? description,
    String? notes,
    String? initialNotesTrimmed,
    bool? reconciled,
    List<String>? tags,
    List<EditorSplitLine>? splitLines,
    bool? isSubmittingSplits,
    Object? amountError = _editorSentinel,
    List<EditorBudgetOption>? budgets,
    bool? budgetsLoaded,
    List<String>? availableTags,
    Object? defaults = _editorSentinel,
    Object? existing = _editorSentinel,
    Object? effect = _editorSentinel,
  }) {
    return TransactionEditorState(
      initialized: initialized ?? this.initialized,
      isEditing: isEditing ?? this.isEditing,
      isDuplicate: isDuplicate ?? this.isDuplicate,
      isReadOnlySplit: isReadOnlySplit ?? this.isReadOnlySplit,
      type: type ?? this.type,
      date: identical(date, _editorSentinel) ? this.date : date as DateTime?,
      sourceAccountId: identical(sourceAccountId, _editorSentinel)
          ? this.sourceAccountId
          : sourceAccountId as String?,
      destinationAccountId: identical(destinationAccountId, _editorSentinel)
          ? this.destinationAccountId
          : destinationAccountId as String?,
      categoryId: identical(categoryId, _editorSentinel)
          ? this.categoryId
          : categoryId as String?,
      budgetId: identical(budgetId, _editorSentinel)
          ? this.budgetId
          : budgetId as String?,
      budgetName: identical(budgetName, _editorSentinel)
          ? this.budgetName
          : budgetName as String?,
      piggyBankId: identical(piggyBankId, _editorSentinel)
          ? this.piggyBankId
          : piggyBankId as String?,
      piggyBankName: identical(piggyBankName, _editorSentinel)
          ? this.piggyBankName
          : piggyBankName as String?,
      foreignAmountMinor: identical(foreignAmountMinor, _editorSentinel)
          ? this.foreignAmountMinor
          : foreignAmountMinor as int?,
      foreignCurrencyCode: identical(foreignCurrencyCode, _editorSentinel)
          ? this.foreignCurrencyCode
          : foreignCurrencyCode as String?,
      foreignCurrencySymbol: identical(foreignCurrencySymbol, _editorSentinel)
          ? this.foreignCurrencySymbol
          : foreignCurrencySymbol as String?,
      foreignCurrencyDecimalPlaces:
          identical(foreignCurrencyDecimalPlaces, _editorSentinel)
              ? this.foreignCurrencyDecimalPlaces
              : foreignCurrencyDecimalPlaces as int?,
      counterpartyName: identical(counterpartyName, _editorSentinel)
          ? this.counterpartyName
          : counterpartyName as String?,
      pendingAttachments: pendingAttachments ?? this.pendingAttachments,
      smartDefaultsApplied: smartDefaultsApplied ?? this.smartDefaultsApplied,
      currencyCode: currencyCode ?? this.currencyCode,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      decimalPlaces: decimalPlaces ?? this.decimalPlaces,
      calculatorExpression: calculatorExpression ?? this.calculatorExpression,
      description: description ?? this.description,
      notes: notes ?? this.notes,
      initialNotesTrimmed: initialNotesTrimmed ?? this.initialNotesTrimmed,
      reconciled: reconciled ?? this.reconciled,
      tags: tags ?? this.tags,
      splitLines: splitLines ?? this.splitLines,
      isSubmittingSplits: isSubmittingSplits ?? this.isSubmittingSplits,
      amountError: identical(amountError, _editorSentinel)
          ? this.amountError
          : amountError as String?,
      budgets: budgets ?? this.budgets,
      budgetsLoaded: budgetsLoaded ?? this.budgetsLoaded,
      availableTags: availableTags ?? this.availableTags,
      defaults: identical(defaults, _editorSentinel)
          ? this.defaults
          : defaults as EditorDefaults?,
      existing: identical(existing, _editorSentinel)
          ? this.existing
          : existing as TransactionEntity?,
      effect: identical(effect, _editorSentinel)
          ? this.effect
          : effect as TransactionEditorEffect?,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TransactionEditorState &&
        other.initialized == initialized &&
        other.isEditing == isEditing &&
        other.isDuplicate == isDuplicate &&
        other.isReadOnlySplit == isReadOnlySplit &&
        other.type == type &&
        other.date == date &&
        other.sourceAccountId == sourceAccountId &&
        other.destinationAccountId == destinationAccountId &&
        other.categoryId == categoryId &&
        other.budgetId == budgetId &&
        other.budgetName == budgetName &&
        other.piggyBankId == piggyBankId &&
        other.piggyBankName == piggyBankName &&
        other.foreignAmountMinor == foreignAmountMinor &&
        other.foreignCurrencyCode == foreignCurrencyCode &&
        other.foreignCurrencySymbol == foreignCurrencySymbol &&
        other.foreignCurrencyDecimalPlaces == foreignCurrencyDecimalPlaces &&
        other.counterpartyName == counterpartyName &&
        listEquals(other.pendingAttachments, pendingAttachments) &&
        other.smartDefaultsApplied == smartDefaultsApplied &&
        other.currencyCode == currencyCode &&
        other.currencySymbol == currencySymbol &&
        other.decimalPlaces == decimalPlaces &&
        other.calculatorExpression == calculatorExpression &&
        other.description == description &&
        other.notes == notes &&
        other.initialNotesTrimmed == initialNotesTrimmed &&
        other.reconciled == reconciled &&
        listEquals(other.tags, tags) &&
        listEquals(other.splitLines, splitLines) &&
        other.isSubmittingSplits == isSubmittingSplits &&
        other.amountError == amountError &&
        listEquals(other.budgets, budgets) &&
        other.budgetsLoaded == budgetsLoaded &&
        listEquals(other.availableTags, availableTags) &&
        other.defaults == defaults &&
        other.existing == existing &&
        other.effect == effect;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        initialized,
        isEditing,
        isDuplicate,
        isReadOnlySplit,
        type,
        date,
        sourceAccountId,
        destinationAccountId,
        categoryId,
        budgetId,
        budgetName,
        piggyBankId,
        piggyBankName,
        foreignAmountMinor,
        foreignCurrencyCode,
        foreignCurrencySymbol,
        foreignCurrencyDecimalPlaces,
        counterpartyName,
        Object.hashAll(pendingAttachments),
        smartDefaultsApplied,
        currencyCode,
        currencySymbol,
        decimalPlaces,
        calculatorExpression,
        description,
        notes,
        initialNotesTrimmed,
        reconciled,
        Object.hashAll(tags),
        Object.hashAll(splitLines),
        isSubmittingSplits,
        amountError,
        Object.hashAll(budgets),
        budgetsLoaded,
        Object.hashAll(availableTags),
        defaults,
        existing,
        effect,
      ]);
}
