import 'dart:math' as math;

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_state.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_state.dart';
import 'package:amberfly/features/transactions/presentation/widgets/account_picker_sheet.dart';
import 'package:amberfly/features/transactions/presentation/widgets/budget_picker_sheet.dart';
import 'package:amberfly/features/transactions/presentation/widgets/category_picker_sheet.dart';
import 'package:amberfly/features/transactions/presentation/widgets/editor_extras_sheets.dart';
import 'package:amberfly/features/transactions/presentation/widgets/editor_sections.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class TransactionEditorScreen extends StatelessWidget {
  const TransactionEditorScreen({super.key, this.transactionId, this.duplicateFromId});

  final String? transactionId;
  final String? duplicateFromId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TransactionsBloc>(
          create: (_) => sl<TransactionsBloc>()
            ..add(TransactionsEvent.loadEditor(
              transactionId: transactionId,
              duplicateFromId: duplicateFromId,
            )),
        ),
        BlocProvider<TransactionEditorBloc>(
          create: (_) => sl<TransactionEditorBloc>()
            ..add(const TransactionEditorBudgetsRequested())
            ..add(const TransactionEditorTagsRequested()),
        ),
      ],
      child: _TransactionEditorView(
        transactionId: transactionId,
        duplicateFromId: duplicateFromId,
      ),
    );
  }
}

class _TransactionEditorView extends StatelessWidget {
  const _TransactionEditorView({this.transactionId, this.duplicateFromId});

  final String? transactionId;
  final String? duplicateFromId;

  bool get _isEditing => transactionId != null && transactionId!.isNotEmpty;
  bool get _isDuplicate => duplicateFromId != null && duplicateFromId!.isNotEmpty;

  Future<void> _queueAttachmentsAndPop(
    BuildContext context, {
    required String? attachableId,
    required List<({String sourceFilePath, String filename})> pending,
  }) async {
    if (attachableId != null && attachableId.isNotEmpty && pending.isNotEmpty) {
      final repo = sl<TransactionsRepository>();
      for (final att in pending) {
        await repo.queueAttachmentUpload(
          journalId: attachableId,
          sourceFilePath: att.sourceFilePath,
          filename: att.filename,
        );
      }
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: dockClearedSnackBarMargin(context),
        content: Text('transactions.saved_local'.tr()),
      ),
    );
    context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    return Scaffold(
      backgroundColor: palette.bg,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<TransactionsBloc, TransactionsState>(
              listenWhen: (prev, curr) {
                if (curr is! TransactionsLoaded) return false;
                if (prev is! TransactionsLoaded) return true;
                return curr.effect != null && prev.effect != curr.effect;
              },
              listener: (context, state) async {
                if (state is! TransactionsLoaded) return;
                final editorBloc = context.read<TransactionEditorBloc>();
                if (!editorBloc.state.initialized) {
                  editorBloc.add(TransactionEditorInitialized(
                    defaults: state.editorDefaults,
                    existing: state.editingTransaction,
                    isEditing: _isEditing,
                    isDuplicate: _isDuplicate,
                    isReadOnlySplit: _isEditing &&
                        (state.editingTransaction?.splitCount ?? 1) > 1 &&
                        (state.editingTransaction?.type !=
                                TransactionTypes.withdrawal ||
                            (state.editingTransaction?.remoteId?.isEmpty ??
                                true)),
                  ));
                }
                final effect = state.effect;
                if (effect == null) return;
                switch (effect) {
                  case TransactionsSaved():
                    final saved = state.editingTransaction;
                    final savedId = saved == null
                        ? null
                        : ((saved.transactionJournalId?.isNotEmpty == true)
                            ? saved.transactionJournalId!
                            : saved.localId);
                    await _queueAttachmentsAndPop(
                      context,
                      attachableId: savedId,
                      pending: editorBloc.state.pendingAttachments,
                    );
                  case TransactionsDeleted():
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        behavior: SnackBarBehavior.floating,
                        margin: dockClearedSnackBarMargin(context),
                        content: Text('transactions.deleted_local'.tr()),
                      ),
                    );
                    context.pop(true);
                  case TransactionsActionFailed(:final error):
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(error.displayMessage)));
                    context.read<TransactionsBloc>().add(const TransactionsEvent.effectCleared());
                }
              },
            ),
            BlocListener<TransactionEditorBloc, TransactionEditorState>(
              listenWhen: (prev, curr) => curr.effect != null && prev.effect != curr.effect,
              listener: (context, state) async {
                final effect = state.effect;
                if (effect == null) return;
                final editorBloc = context.read<TransactionEditorBloc>();
                editorBloc.add(const TransactionEditorEffectCleared());
                switch (effect) {
                  case TransactionEditorSubmitReady(:final draft):
                    context.read<TransactionsBloc>().add(TransactionsEvent.saveTransaction(
                          transactionId: transactionId,
                          draft: draft,
                        ));
                  case TransactionEditorSplitSaved(:final primaryAttachableId):
                    await _queueAttachmentsAndPop(
                      context,
                      attachableId: primaryAttachableId,
                      pending: state.pendingAttachments,
                    );
                  case TransactionEditorSplitSaveFailed(:final message):
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(message)));
                  case TransactionEditorValidationFailed(:final messageKey):
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(messageKey.tr())));
                }
              },
            ),
          ],
          child: BlocBuilder<TransactionsBloc, TransactionsState>(
            buildWhen: (prev, curr) {
              if (prev.runtimeType != curr.runtimeType) return true;
              if (prev is TransactionsLoaded && curr is TransactionsLoaded) {
                return prev.editorDefaults != curr.editorDefaults ||
                    prev.editingTransaction != curr.editingTransaction ||
                    prev.isSubmitting != curr.isSubmitting;
              }
              return prev != curr;
            },
            builder: (context, state) => switch (state) {
              TransactionsInitial() || TransactionsLoading() =>
                DelayedLoadingView(semanticLabel: 'common.loading'.tr()),
              TransactionsFailure(:final error) => ErrorStateView(
                  title: 'common.error_title'.tr(),
                  message: error.displayMessage,
                  retryLabel: 'common.retry'.tr(),
                  onRetry: () => context.read<TransactionsBloc>().add(
                        TransactionsEvent.loadEditor(
                          transactionId: transactionId,
                          duplicateFromId: duplicateFromId,
                        ),
                      ),
                ),
              TransactionsLoaded() => _EditorForm(
                  isSubmitting: state.isSubmitting,
                  keyboardOpen: keyboardOpen,
                  onCancel: () => context.pop(),
                  onDelete: _isEditing &&
                          (state.editingTransaction?.splitCount ?? 1) <= 1
                      ? () => context.read<TransactionsBloc>().add(
                            TransactionsEvent.deleteTransaction(transactionId!),
                          )
                      : null,
                ),
            },
          ),
        ),
      ),
    );
  }
}

class _EditorForm extends StatefulWidget {
  const _EditorForm({
    required this.isSubmitting,
    this.keyboardOpen = false,
    required this.onCancel,
    this.onDelete,
  });

  final bool isSubmitting;
  final bool keyboardOpen;
  final VoidCallback onCancel;
  final VoidCallback? onDelete;

  @override
  State<_EditorForm> createState() => _EditorFormState();
}

class _EditorFormState extends State<_EditorForm> {
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final ValueNotifier<bool> _showDescription = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    final initial = context.read<TransactionEditorBloc>().state;
    if (initial.initialized) {
      _descriptionController.text = initial.description;
      _notesController.text = initial.notes;
      _showDescription.value = initial.description.isNotEmpty;
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _notesController.dispose();
    _showDescription.dispose();
    super.dispose();
  }

  String _fallbackDescription(String type) => switch (type) {
        TransactionTypes.deposit => 'transactions.type_deposit'.tr(),
        TransactionTypes.transfer => 'transactions.type_transfer'.tr(),
        _ => 'transactions.type_withdrawal'.tr(),
      };

  Future<void> _openAccountPicker(
    TransactionEditorState state, {
    required bool isSource,
    required String title,
  }) async {
    if (state.isReadOnlySplit || state.isReconciledLocked) return;
    FocusScope.of(context).unfocus();
    final allAccounts = state.defaults?.accounts ?? const <EditorAccountOption>[];
    final otherSelectedId = state.isTransfer
        ? (isSource ? state.destinationAccountId : state.sourceAccountId)
        : null;
    final otherAccount = otherSelectedId == null
        ? null
        : allAccounts.where((a) => a.id == otherSelectedId).firstOrNull;
    final eligibleAccounts = allAccounts.where((a) {
      if (!FireflyAccountTypes.isWalletSelectableForType(a.type, state.type)) {
        return false;
      }
      if (state.isTransfer && otherAccount != null) {
        return FireflyAccountTypes.canTransferBetween(
          isSource ? a.type : otherAccount.type,
          isSource ? otherAccount.type : a.type,
        );
      }
      return true;
    }).toList();
    final result = await AccountPickerSheet.show(
      context: context,
      title: title,
      accounts: eligibleAccounts,
      selectedAccountId: isSource ? state.sourceAccountId : state.destinationAccountId,
      excludedAccountId: otherSelectedId,
    );
    if (result == null || !mounted) return;
    context.read<TransactionEditorBloc>().add(
          TransactionEditorAccountSelected(isSource: isSource, accountId: result.accountId),
        );
  }

  Future<void> _openCategoryPicker(TransactionEditorState state) async {
    if (state.isReadOnlySplit) return;
    FocusScope.of(context).unfocus();
    final result = await CategoryPickerSheet.show(
      context: context,
      categories: state.defaults?.categories ?? const <EditorCategoryOption>[],
      mruCategories: state.defaults?.mruCategories ?? const <EditorCategoryOption>[],
      selectedCategoryId: state.categoryId,
      transactionType: state.type,
    );
    if (result == null || !mounted) return;
    context
        .read<TransactionEditorBloc>()
        .add(TransactionEditorCategorySelected(result.categoryId));
  }

  Future<void> _openBudgetPicker(TransactionEditorState state) async {
    if (state.isReadOnlySplit) return;
    FocusScope.of(context).unfocus();
    final result = await BudgetPickerSheet.show(
      context: context,
      budgets: state.budgets,
      selectedBudgetId: state.budgetId,
    );
    if (result == null || !mounted) return;
    context.read<TransactionEditorBloc>().add(
          TransactionEditorBudgetSelected(
            budgetId: result.budgetId,
            budgetName: result.budgetName,
          ),
        );
  }

  Future<void> _openSplitCategoryPicker(
    TransactionEditorState state,
    EditorSplitLine line,
  ) async {
    if (!state.canAddSplit) return;
    FocusScope.of(context).unfocus();
    final categories = state.defaults?.categories ?? const <EditorCategoryOption>[];
    final result = await CategoryPickerSheet.show(
      context: context,
      categories: categories,
      mruCategories: state.defaults?.mruCategories ?? const <EditorCategoryOption>[],
      selectedCategoryId: line.categoryId,
      transactionType: TransactionTypes.withdrawal,
    );
    if (result == null || !mounted) return;
    final picked = categories.where((c) => c.id == result.categoryId).firstOrNull;
    context.read<TransactionEditorBloc>().add(
          TransactionEditorSplitCategorySelected(
            splitId: line.id,
            categoryId: result.categoryId,
            categoryName: picked?.name,
          ),
        );
  }

  Future<void> _openSplitBudgetPicker(
    TransactionEditorState state,
    EditorSplitLine line,
  ) async {
    if (!state.canAddSplit) return;
    FocusScope.of(context).unfocus();
    final result = await BudgetPickerSheet.show(
      context: context,
      budgets: state.budgets,
      selectedBudgetId: line.budgetId,
    );
    if (result == null || !mounted) return;
    context.read<TransactionEditorBloc>().add(
          TransactionEditorSplitBudgetSelected(
            splitId: line.id,
            budgetId: result.budgetId,
            budgetName: result.budgetName,
          ),
        );
  }

  Future<void> _pickDate(DateTime current) async {
    FocusScope.of(context).unfocus();
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    context.read<TransactionEditorBloc>().add(TransactionEditorDateChanged(
          DateTime(picked.year, picked.month, picked.day, current.hour, current.minute),
        ));
  }

  Future<void> _pickTime(DateTime current) async {
    FocusScope.of(context).unfocus();
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );
    if (picked == null || !mounted) return;
    context.read<TransactionEditorBloc>().add(TransactionEditorDateChanged(
          DateTime(current.year, current.month, current.day, picked.hour, picked.minute),
        ));
  }

  Future<void> _confirmDelete(TransactionEditorState state) async {
    if (widget.onDelete == null || state.isReadOnlySplit) return;
    if (await showEditorDeleteDialog(context)) widget.onDelete!();
  }

  Widget _buildDescriptionSection(
    BuildContext context,
    TransactionEditorState state,
    TransactionEditorBloc bloc,
  ) {
    return ValueListenableBuilder<bool>(
      valueListenable: _showDescription,
      builder: (context, showDesc, _) {
        if (!showDesc && state.description.isEmpty) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.s8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              EditorDescriptionField(
                controller: _descriptionController,
                enabled: !state.isReadOnlySplit,
                hintText: state.splitLines.isNotEmpty
                    ? 'transactions.description_hint_split'.tr()
                    : null,
                onChanged: (v) => bloc.add(
                  TransactionEditorDescriptionChanged(v),
                ),
              ),
              if (state.isWithdrawal || state.isDeposit)
                Builder(
                  builder: (context) {
                    final pool = state.isDeposit
                        ? (state.defaults?.revenueCounterparties ??
                            const <String>[])
                        : (state.defaults?.expenseCounterparties ??
                            const <String>[]);
                    final query = state.description.trim().toLowerCase();
                    final matches = pool
                        .where((c) => query.isEmpty
                            ? c == state.counterpartyName
                            : c.toLowerCase().contains(query))
                        .take(6)
                        .toList();
                    if (matches.isEmpty && pool.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    final display =
                        matches.isNotEmpty ? matches : pool.take(6).toList();
                    return Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.s6),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final name in display) ...[
                              FilterChip(
                                selected: state.counterpartyName == name,
                                label: Text(
                                  name,
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                showCheckmark: false,
                                shape: const StadiumBorder(),
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                onSelected: (state.isReadOnlySplit ||
                                        state.isReconciledLocked)
                                    ? null
                                    : (sel) => bloc.add(
                                          TransactionEditorCounterpartyChanged(
                                            sel ? name : null,
                                          ),
                                        ),
                              ),
                              const SizedBox(width: AppSpacing.s6),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransactionEditorBloc, TransactionEditorState>(
      listenWhen: (prev, curr) => !prev.initialized && curr.initialized,
      listener: (_, state) {
        if (_descriptionController.text != state.description) {
          _descriptionController.text = state.description;
        }
        if (_notesController.text != state.notes) _notesController.text = state.notes;
        if (state.description.isNotEmpty && !_showDescription.value) {
          _showDescription.value = true;
        }
      },
      builder: (context, state) {
        if (!state.initialized) {
          return DelayedLoadingView(semanticLabel: 'common.loading'.tr());
        }
        final bloc = context.read<TransactionEditorBloc>();
        final accounts = state.defaults?.accounts ?? const <EditorAccountOption>[];
        final categories = state.defaults?.categories ?? const <EditorCategoryOption>[];
        final date = state.date ?? DateTime.now();
        final source = accounts.where((a) => a.id == state.sourceAccountId).firstOrNull;
        final dest = accounts.where((a) => a.id == state.destinationAccountId).firstOrNull;
        final category = categories.where((c) => c.id == state.categoryId).firstOrNull;
        final budget = state.budgets.where((b) => b.id == state.budgetId).firstOrNull;
        final budgetLabel = budget?.name ??
            (state.hasBudgetId
                ? (state.budgetName?.isNotEmpty == true ? state.budgetName! : state.budgetId!)
                : 'transactions.select_budget'.tr());
        final saveEnabled = !state.isReadOnlySplit &&
            !widget.isSubmitting &&
            !state.isSubmittingSplits;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final fieldsLocked =
                      state.isReadOnlySplit || state.isReconciledLocked;
                  final isCompact = constraints.maxHeight < 576.0;
                  final showKeypad = !widget.keyboardOpen && !isCompact;
                  final keypadHeight = showKeypad
                      ? math.min(
                          (constraints.maxHeight * 0.40).clamp(248.0, 320.0),
                          math.max(216.0, constraints.maxHeight - 360.0),
                        )
                      : 0.0;
                  final pickers = EditorPickersSection(
                    isTransfer: state.isTransfer,
                    isDeposit: state.isDeposit,
                    isReconciliation: state.isReconciliation,
                    sourceAccount: source,
                    destAccount: dest,
                    selectedCategory: category,
                    showBudgetPicker: state.showBudgetPicker,
                    budgetLabel: budgetLabel,
                    hasBudgetId: state.hasBudgetId,
                    showBudgetRuleHint: state.showBudgetRuleHint,
                    onPickSourceAccount: fieldsLocked
                        ? null
                        : () => _openAccountPicker(
                              state,
                              isSource: true,
                              title: state.isTransfer
                                  ? 'transactions.from_picker_btn'.tr()
                                  : 'transactions.select_account'.tr(),
                            ),
                    onPickDestAccount: fieldsLocked
                        ? null
                        : () => _openAccountPicker(
                              state,
                              isSource: false,
                              title: state.isTransfer
                                  ? 'transactions.to_picker_btn'.tr()
                                  : 'transactions.select_account'.tr(),
                            ),
                    onPickCategory: () => _openCategoryPicker(state),
                    onPickBudget: () => _openBudgetPicker(state),
                  );
                  final formBody = state.splitLines.isNotEmpty
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildDescriptionSection(context, state, bloc),
                            EditorNotesField(
                              controller: _notesController,
                              enabled: !state.isReadOnlySplit,
                              onChanged: (v) => bloc.add(
                                TransactionEditorNotesChanged(v),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.s8),
                            EditorSplitLinesSection(
                              splitLines: state.splitLines,
                              categories: categories,
                              budgets: state.budgets,
                              currencySymbol: state.currencySymbol,
                              enabled: saveEnabled,
                              amountEnabled: !state.isReconciledLocked,
                              onAmountChanged: (id, v) => bloc.add(
                                TransactionEditorSplitAmountChanged(
                                  splitId: id,
                                  amountExpression: v,
                                ),
                              ),
                              onNotesChanged: (id, v) => bloc.add(
                                TransactionEditorSplitNotesChanged(
                                  splitId: id,
                                  notes: v,
                                ),
                              ),
                              onPickCategory: (line) =>
                                  _openSplitCategoryPicker(state, line),
                              onPickBudget: (line) =>
                                  _openSplitBudgetPicker(state, line),
                              onRemove: (id) async {
                                final line = state.splitLines
                                    .where((l) => l.id == id)
                                    .firstOrNull;
                                if (line?.localId != null) {
                                  final confirmed = await showDialog<bool>(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: Text(
                                        'transactions.remove_split_title'.tr(),
                                      ),
                                      content: Text(
                                        'transactions.remove_split_confirm'
                                            .tr(),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.of(ctx).pop(false),
                                          child: Text('common.cancel'.tr()),
                                        ),
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.of(ctx).pop(true),
                                          child: Text(
                                            'transactions.remove_split'.tr(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (confirmed != true || !mounted) {
                                    return;
                                  }
                                }
                                bloc.add(TransactionEditorSplitRemoved(id));
                              },
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildDescriptionSection(context, state, bloc),
                            EditorNotesField(
                              controller: _notesController,
                              enabled: !state.isReadOnlySplit,
                              expands: false,
                              onChanged: (v) => bloc.add(
                                TransactionEditorNotesChanged(v),
                              ),
                            ),
                            if (widget.onDelete != null &&
                                !state.isReadOnlySplit)
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton.icon(
                                  onPressed: widget.isSubmitting
                                      ? null
                                      : () => _confirmDelete(state),
                                  style: TextButton.styleFrom(
                                    foregroundColor:
                                        AmberflyThemeExtension.of(context)
                                            .expenseText,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.s4,
                                    ),
                                    minimumSize: const Size(
                                      AppSpacing.minTouchTarget,
                                      AppSpacing.minTouchTarget,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    size: AppSpacing.iconSm,
                                  ),
                                  label: Text('common.delete'.tr()),
                                ),
                              ),
                          ],
                        );
                  final metadataStrip = ValueListenableBuilder<bool>(
                    valueListenable: _showDescription,
                    builder: (context, showDesc, _) => EditorMetadataStrip(
                      reconciled: state.reconciled,
                      isReconciliation: state.isReconciliation,
                      tags: state.tags,
                      enabled: !state.isReadOnlySplit,
                      showBudgetRuleHint: false,
                      showAddSplit: state.canAddSplit,
                      showDescriptionToggle: true,
                      descriptionExpanded:
                          showDesc || state.description.isNotEmpty,
                      onToggleDescription: () =>
                          _showDescription.value = !_showDescription.value,
                      onReconciledChanged: (value) => bloc.add(
                        TransactionEditorReconciledChanged(value),
                      ),
                      onReconciliationChanged: fieldsLocked
                          ? null
                          : (value) => bloc.add(
                                TransactionEditorTypeChanged(
                                  value
                                      ? TransactionTypes.reconciliation
                                      : TransactionTypes.withdrawal,
                                ),
                              ),
                      onAddSplit: () =>
                          bloc.add(const TransactionEditorSplitAdded()),
                      onAddTag: () async {
                        FocusScope.of(context).unfocus();
                        final tag = await showEditorAddTagDialog(
                          context,
                          suggestedTags: state.availableTags,
                        );
                        if (tag == null || !mounted) return;
                        bloc.add(TransactionEditorTagAdded(tag));
                      },
                      onRemoveTag: (tag) =>
                          bloc.add(TransactionEditorTagRemoved(tag)),
                      piggyBankLabel: state.piggyBankName,
                      hasPiggyBank: state.hasPiggyBank,
                      onPickPiggyBank: state.showPiggyBankPicker
                          ? () async {
                              FocusScope.of(context).unfocus();
                              final res = await PiggyBankPickerSheet.show(
                                context,
                                piggyBanks: state.defaults?.piggyBanks ??
                                    const <EditorPiggyBankOption>[],
                                selectedId: state.piggyBankId,
                              );
                              if (res == null || !mounted) return;
                              bloc.add(
                                TransactionEditorPiggyBankSelected(
                                  piggyBankId: res.id,
                                  piggyBankName: res.name,
                                ),
                              );
                            }
                          : null,
                      attachmentCount: state.pendingAttachments.length,
                      onAttach: !state.isReadOnlySplit
                          ? () async {
                              FocusScope.of(context).unfocus();
                              final files = await FilePicker.pickFiles(
                                type: FileType.custom,
                                allowedExtensions: const <String>[
                                  'pdf',
                                  'jpg',
                                  'jpeg',
                                  'png',
                                  'webp',
                                ],
                              );
                              if (files.isEmpty || !mounted) return;
                              for (final file in files) {
                                final path = file.path;
                                if (path == null || path.isEmpty) continue;
                                bloc.add(
                                  TransactionEditorPendingAttachmentAdded(
                                    sourceFilePath: path,
                                    filename: file.name,
                                  ),
                                );
                              }
                            }
                          : null,
                    ),
                  );
                  final amountRow = EditorAmountDisplayRow(
                    currencySymbol: state.currencySymbol,
                    expression: state.displayExpression,
                    isPlaceholder: state.calculatorExpression.isEmpty,
                    errorText: state.amountError?.tr(),
                    type: state.type,
                    foreignBadge: state.hasForeignCurrency
                        ? '${state.foreignCurrencyCode} ${MoneyUtils.toApiDecimalString(state.foreignAmountMinor!, decimalPlaces: state.foreignCurrencyDecimalPlaces ?? 2)}'
                        : null,
                    onCurrencyTap: (!fieldsLocked &&
                            (state.defaults?.currencies.isNotEmpty ?? false))
                        ? () async {
                            FocusScope.of(context).unfocus();
                            final res = await ForeignCurrencySheet.show(
                              context,
                              currencies: state.defaults?.currencies ??
                                  const <EditorCurrencyOption>[],
                              primaryCurrencyCode: state.currencyCode,
                              initialCode: state.foreignCurrencyCode,
                              initialAmountMinor: state.foreignAmountMinor,
                            );
                            if (res == null || !mounted) return;
                            bloc.add(
                              TransactionEditorForeignCurrencyChanged(
                                amountMinor: res.amountMinor,
                                currencyCode: res.currencyCode,
                                currencySymbol: res.currencySymbol,
                                decimalPlaces: res.decimalPlaces,
                              ),
                            );
                          }
                        : null,
                    onBackspace: fieldsLocked
                        ? null
                        : () {
                            if (state.calculatorExpression.isNotEmpty) {
                              HapticFeedback.selectionClick();
                            }
                            bloc.add(const TransactionEditorBackspacePressed());
                          },
                    onClear: fieldsLocked
                        ? null
                        : () {
                            if (state.calculatorExpression.isNotEmpty) {
                              HapticFeedback.mediumImpact();
                            }
                            bloc.add(const TransactionEditorExpressionCleared());
                          },
                  );
                  final topBar = EditorTopBar(
                    isSubmitting: widget.isSubmitting,
                    saveEnabled: saveEnabled,
                    saveHighlighted: saveEnabled &&
                        state.calculatorExpression.trim().isNotEmpty &&
                        state.amountError == null,
                    onCancel: widget.onCancel,
                    onSave: () {
                      if (!saveEnabled) return;
                      FocusScope.of(context).unfocus();
                      bloc.add(TransactionEditorSubmitRequested(
                        fallbackDescription: _fallbackDescription(state.type),
                      ));
                    },
                    typeSelector: EditorTypeSegmentSelector(
                      selectedType: state.type,
                      enabled: !fieldsLocked,
                      onChanged: (next) =>
                          bloc.add(TransactionEditorTypeChanged(next)),
                    ),
                  );
                  if (isCompact) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        topBar,
                        const SizedBox(height: AppSpacing.s12),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                pickers,
                                const SizedBox(height: AppSpacing.s12),
                                formBody,
                                const SizedBox(height: AppSpacing.s8),
                                metadataStrip,
                                if (state.isReadOnlySplit) ...[
                                  const SizedBox(height: AppSpacing.s8),
                                  const EditorReadOnlySplitBanner(),
                                ],
                                if (state.isReconciledLocked) ...[
                                  const SizedBox(height: AppSpacing.s8),
                                  const EditorReconciledLockedBanner(),
                                ],
                                const SizedBox(height: AppSpacing.s8),
                                amountRow,
                                if (!widget.keyboardOpen) ...[
                                  const SizedBox(height: AppSpacing.s8),
                                  EditorDateTimeStrip(
                                    date: date,
                                    onPickDate: () => _pickDate(date),
                                    onPickTime: () => _pickTime(date),
                                  ),
                                ],
                                const SizedBox(height: AppSpacing.s8),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      topBar,
                      const SizedBox(height: AppSpacing.s12),
                      pickers,
                      const SizedBox(height: AppSpacing.s12),
                      Expanded(
                        child: SingleChildScrollView(child: formBody),
                      ),
                      const SizedBox(height: AppSpacing.s8),
                      metadataStrip,
                      if (state.isReadOnlySplit) ...[
                        const SizedBox(height: AppSpacing.s8),
                        const EditorReadOnlySplitBanner(),
                      ],
                      if (state.isReconciledLocked) ...[
                        const SizedBox(height: AppSpacing.s8),
                        const EditorReconciledLockedBanner(),
                      ],
                      const SizedBox(height: AppSpacing.s8),
                      amountRow,
                      if (showKeypad)
                        EditorKeypadFooter(
                          keypadHeight: keypadHeight,
                          enabled: saveEnabled && !state.isReconciledLocked,
                          date: date,
                          onDigit: (d) =>
                              bloc.add(TransactionEditorDigitPressed(d)),
                          onOperator: (op) =>
                              bloc.add(TransactionEditorOperatorPressed(op)),
                          onDecimal: () =>
                              bloc.add(const TransactionEditorDecimalPressed()),
                          onEquals: () =>
                              bloc.add(const TransactionEditorEqualsPressed()),
                          onPickDate: () => _pickDate(date),
                          onPickTime: () => _pickTime(date),
                        ),
                      const SizedBox(height: AppSpacing.s8),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
