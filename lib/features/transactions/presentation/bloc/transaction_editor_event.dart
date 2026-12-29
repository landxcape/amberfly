import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';

sealed class TransactionEditorEvent {
  const TransactionEditorEvent();
}

final class TransactionEditorBudgetsRequested extends TransactionEditorEvent {
  const TransactionEditorBudgetsRequested();
}

final class TransactionEditorTagsRequested extends TransactionEditorEvent {
  const TransactionEditorTagsRequested();
}

final class TransactionEditorInitialized extends TransactionEditorEvent {
  const TransactionEditorInitialized({
    required this.defaults,
    required this.existing,
    required this.isEditing,
    required this.isDuplicate,
    required this.isReadOnlySplit,
  });

  final EditorDefaults? defaults;
  final TransactionEntity? existing;
  final bool isEditing;
  final bool isDuplicate;
  final bool isReadOnlySplit;
}

final class TransactionEditorTypeChanged extends TransactionEditorEvent {
  const TransactionEditorTypeChanged(this.type);

  final String type;
}

final class TransactionEditorDateChanged extends TransactionEditorEvent {
  const TransactionEditorDateChanged(this.date);

  final DateTime date;
}

final class TransactionEditorAccountSelected extends TransactionEditorEvent {
  const TransactionEditorAccountSelected({
    required this.isSource,
    required this.accountId,
  });

  final bool isSource;
  final String? accountId;
}

final class TransactionEditorCategorySelected extends TransactionEditorEvent {
  const TransactionEditorCategorySelected(this.categoryId);

  final String? categoryId;
}

final class TransactionEditorBudgetSelected extends TransactionEditorEvent {
  const TransactionEditorBudgetSelected({
    required this.budgetId,
    required this.budgetName,
  });

  final String? budgetId;
  final String? budgetName;
}

final class TransactionEditorPiggyBankSelected extends TransactionEditorEvent {
  const TransactionEditorPiggyBankSelected({
    required this.piggyBankId,
    required this.piggyBankName,
  });

  final String? piggyBankId;
  final String? piggyBankName;
}

final class TransactionEditorForeignCurrencyChanged
    extends TransactionEditorEvent {
  const TransactionEditorForeignCurrencyChanged({
    this.amountMinor,
    this.currencyCode,
    this.currencySymbol,
    this.decimalPlaces,
  });

  final int? amountMinor;
  final String? currencyCode;
  final String? currencySymbol;
  final int? decimalPlaces;
}

final class TransactionEditorCounterpartyChanged
    extends TransactionEditorEvent {
  const TransactionEditorCounterpartyChanged(this.name);

  final String? name;
}

final class TransactionEditorPendingAttachmentAdded
    extends TransactionEditorEvent {
  const TransactionEditorPendingAttachmentAdded({
    required this.sourceFilePath,
    required this.filename,
  });

  final String sourceFilePath;
  final String filename;
}

final class TransactionEditorPendingAttachmentRemoved
    extends TransactionEditorEvent {
  const TransactionEditorPendingAttachmentRemoved(this.index);

  final int index;
}

final class TransactionEditorDescriptionChanged extends TransactionEditorEvent {
  const TransactionEditorDescriptionChanged(this.description);

  final String description;
}

final class TransactionEditorNotesChanged extends TransactionEditorEvent {
  const TransactionEditorNotesChanged(this.notes);

  final String notes;
}

final class TransactionEditorSplitAdded extends TransactionEditorEvent {
  const TransactionEditorSplitAdded();
}

final class TransactionEditorSplitGroupRequested extends TransactionEditorEvent {
  const TransactionEditorSplitGroupRequested({
    required this.remoteId,
    required this.primaryLocalId,
  });

  final String remoteId;
  final String primaryLocalId;
}

final class TransactionEditorSplitRemoved extends TransactionEditorEvent {
  const TransactionEditorSplitRemoved(this.splitId);

  final String splitId;
}

final class TransactionEditorSplitAmountChanged extends TransactionEditorEvent {
  const TransactionEditorSplitAmountChanged({
    required this.splitId,
    required this.amountExpression,
  });

  final String splitId;
  final String amountExpression;
}

final class TransactionEditorSplitCategorySelected extends TransactionEditorEvent {
  const TransactionEditorSplitCategorySelected({
    required this.splitId,
    required this.categoryId,
    required this.categoryName,
  });

  final String splitId;
  final String? categoryId;
  final String? categoryName;
}

final class TransactionEditorSplitBudgetSelected extends TransactionEditorEvent {
  const TransactionEditorSplitBudgetSelected({
    required this.splitId,
    required this.budgetId,
    required this.budgetName,
  });

  final String splitId;
  final String? budgetId;
  final String? budgetName;
}

final class TransactionEditorSplitNotesChanged extends TransactionEditorEvent {
  const TransactionEditorSplitNotesChanged({
    required this.splitId,
    required this.notes,
  });

  final String splitId;
  final String notes;
}

final class TransactionEditorReconciledChanged extends TransactionEditorEvent {
  const TransactionEditorReconciledChanged(this.reconciled);

  final bool reconciled;
}

final class TransactionEditorTagAdded extends TransactionEditorEvent {
  const TransactionEditorTagAdded(this.tag);

  final String tag;
}

final class TransactionEditorTagRemoved extends TransactionEditorEvent {
  const TransactionEditorTagRemoved(this.tag);

  final String tag;
}

final class TransactionEditorDigitPressed extends TransactionEditorEvent {
  const TransactionEditorDigitPressed(this.digit);

  final String digit;
}

final class TransactionEditorOperatorPressed extends TransactionEditorEvent {
  const TransactionEditorOperatorPressed(this.operatorSymbol);

  final String operatorSymbol;
}

final class TransactionEditorDecimalPressed extends TransactionEditorEvent {
  const TransactionEditorDecimalPressed();
}

final class TransactionEditorBackspacePressed extends TransactionEditorEvent {
  const TransactionEditorBackspacePressed();
}

final class TransactionEditorExpressionCleared extends TransactionEditorEvent {
  const TransactionEditorExpressionCleared();
}

final class TransactionEditorEqualsPressed extends TransactionEditorEvent {
  const TransactionEditorEqualsPressed();
}

final class TransactionEditorSubmitRequested extends TransactionEditorEvent {
  const TransactionEditorSubmitRequested({
    required this.fallbackDescription,
  });

  final String fallbackDescription;
}

final class TransactionEditorEffectCleared extends TransactionEditorEvent {
  const TransactionEditorEffectCleared();
}
