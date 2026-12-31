import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class PiggyBankPickerResult {
  const PiggyBankPickerResult({this.id, this.name});

  final String? id;
  final String? name;
}

class ForeignCurrencyResult {
  const ForeignCurrencyResult({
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

class PiggyBankPickerSheet extends StatelessWidget {
  const PiggyBankPickerSheet({
    super.key,
    required this.piggyBanks,
    this.selectedId,
  });

  final List<EditorPiggyBankOption> piggyBanks;
  final String? selectedId;

  static Future<PiggyBankPickerResult?> show(
    BuildContext context, {
    required List<EditorPiggyBankOption> piggyBanks,
    String? selectedId,
  }) {
    return showFloatingGrainSheet<PiggyBankPickerResult>(
      context: context,
      builder: (_) => PiggyBankPickerSheet(
        piggyBanks: piggyBanks,
        selectedId: selectedId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dividerColor = palette.border.withValues(alpha: 0.45);

    return FloatingGrainSheet(
      maxHeightFactor: 0.72,
      padding: const EdgeInsets.only(bottom: AppSpacing.s12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal,
              AppSpacing.s12,
              AppSpacing.screenHorizontal,
              AppSpacing.s8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'accounts.piggy_banks_title'.tr(),
                    style: textTheme.titleMedium?.copyWith(
                      color: palette.textPrimary,
                    ),
                  ),
                ),
                if (selectedId != null)
                  TextButton(
                    onPressed: () => Navigator.of(context)
                        .pop(const PiggyBankPickerResult()),
                    child: Text('common.clear'.tr()),
                  ),
              ],
            ),
          ),
          Divider(color: dividerColor, height: AppSpacing.hairlineBorder),
          Flexible(
            child: Material(
              type: MaterialType.transparency,
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: piggyBanks.length,
                separatorBuilder: (_, _) => Divider(
                  color: dividerColor,
                  height: AppSpacing.hairlineBorder,
                  indent: AppSpacing.screenHorizontal,
                  endIndent: AppSpacing.screenHorizontal,
                ),
                itemBuilder: (context, index) {
                  final item = piggyBanks[index];
                  final isSelected = item.id == selectedId;
                  final currentStr = MoneyUtils.format(
                    item.currentAmountMinor,
                    currencyCode: '',
                    currencySymbol: item.currencySymbol,
                    decimalPlaces: item.currencyDecimalPlaces,
                  );
                  return ListTile(
                    selected: isSelected,
                    leading: Icon(
                      Icons.savings_outlined,
                      color: isSelected
                          ? palette.accentText
                          : palette.textSecondary,
                    ),
                    title: Text(
                      item.name,
                      style: textTheme.bodyLarge?.copyWith(
                        color: isSelected
                            ? palette.accentText
                            : palette.textPrimary,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                    subtitle: Text(
                      currentStr,
                      style: textTheme.bodySmall?.copyWith(
                        color: palette.textSecondary,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(
                            Icons.check_rounded,
                            color: palette.accentText,
                            size: AppSpacing.iconSm,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(
                      PiggyBankPickerResult(id: item.id, name: item.name),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ForeignCurrencySheet extends StatefulWidget {
  const ForeignCurrencySheet({
    super.key,
    required this.currencies,
    required this.primaryCurrencyCode,
    this.initialCode,
    this.initialAmountMinor,
  });

  final List<EditorCurrencyOption> currencies;
  final String primaryCurrencyCode;
  final String? initialCode;
  final int? initialAmountMinor;

  static Future<ForeignCurrencyResult?> show(
    BuildContext context, {
    required List<EditorCurrencyOption> currencies,
    required String primaryCurrencyCode,
    String? initialCode,
    int? initialAmountMinor,
  }) {
    return showFloatingGrainSheet<ForeignCurrencyResult>(
      context: context,
      builder: (_) => ForeignCurrencySheet(
        currencies: currencies,
        primaryCurrencyCode: primaryCurrencyCode,
        initialCode: initialCode,
        initialAmountMinor: initialAmountMinor,
      ),
    );
  }

  @override
  State<ForeignCurrencySheet> createState() => _ForeignCurrencySheetState();
}

class _ForeignCurrencySheetState extends State<ForeignCurrencySheet> {
  late final TextEditingController _amountController;
  late String _selectedCode;
  String? _amountError;

  List<EditorCurrencyOption> get _candidates {
    final filtered = widget.currencies
        .where((c) => c.code != widget.primaryCurrencyCode)
        .toList();
    return filtered.isNotEmpty ? filtered : widget.currencies;
  }

  EditorCurrencyOption? get _selectedCurrency {
    return _candidates.where((c) => c.code == _selectedCode).firstOrNull ??
        _candidates.firstOrNull;
  }

  @override
  void initState() {
    super.initState();
    final initial = widget.initialCode != null
        ? _candidates.where((c) => c.code == widget.initialCode).firstOrNull
        : null;
    final picked = initial ?? _candidates.firstOrNull;
    _selectedCode = picked?.code ?? 'USD';
    _amountController = TextEditingController(
      text: widget.initialAmountMinor != null && widget.initialAmountMinor! > 0
          ? MoneyUtils.toApiDecimalString(
              widget.initialAmountMinor!,
              decimalPlaces: picked?.decimalPlaces ?? 2,
            )
          : '',
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _apply() {
    final curr = _selectedCurrency;
    if (curr == null) {
      Navigator.of(context).pop(const ForeignCurrencyResult());
      return;
    }
    final minor = MoneyUtils.parseToMinor(
      _amountController.text.trim(),
      decimalPlaces: curr.decimalPlaces,
    );
    if (minor == null || minor <= 0) {
      Navigator.of(context).pop(const ForeignCurrencyResult());
      return;
    }
    if (!FireflyTextUtils.isAmountWithinLimit(
      minor,
      decimalPlaces: curr.decimalPlaces,
    )) {
      setState(() => _amountError = 'transactions.amount_too_large'.tr());
      return;
    }
    Navigator.of(context).pop(
      ForeignCurrencyResult(
        amountMinor: minor,
        currencyCode: curr.code,
        currencySymbol: curr.symbol,
        decimalPlaces: curr.decimalPlaces,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final curr = _selectedCurrency;

    return FloatingGrainSheet(
      maxHeightFactor: 0.72,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.s12,
        AppSpacing.screenHorizontal,
        AppSpacing.s16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'transactions.foreign_currency_title'.tr(),
                    style: textTheme.titleMedium?.copyWith(
                      color: palette.textPrimary,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context)
                      .pop(const ForeignCurrencyResult()),
                  child: Text('common.clear'.tr()),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            if (_candidates.isNotEmpty)
              Wrap(
                spacing: AppSpacing.s6,
                runSpacing: AppSpacing.s6,
                children: [
                  for (final c in _candidates)
                    ChoiceChip(
                      label: Text('${c.code} ${c.symbol}'),
                      selected: c.code == _selectedCode,
                      shape: const StadiumBorder(),
                      onSelected: (_) => setState(() {
                        _selectedCode = c.code;
                        _amountError = null;
                      }),
                    ),
                ],
              ),
            const SizedBox(height: AppSpacing.s12),
            TextField(
              controller: _amountController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              autofocus: true,
              onChanged: (_) {
                if (_amountError != null) {
                  setState(() => _amountError = null);
                }
              },
              decoration: InputDecoration(
                prefixText: curr != null ? '${curr.symbol} ' : null,
                hintText: '0.00',
                errorText: _amountError,
                border: OutlineInputBorder(
                  borderRadius: AppRadius.br12,
                ),
              ),
              onSubmitted: (_) => _apply(),
            ),
            const SizedBox(height: AppSpacing.s12),
            FilledButton(
              onPressed: _apply,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget),
                shape: const RoundedSuperellipseBorder(
                  borderRadius: AppRadius.br12,
                ),
              ),
              child: Text('common.save'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
