import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/business_platform/application/business_trade_rules_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/trade_rules/trade_rules.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_trade_rules_section.dart';

/// Adds one discount. A saved discount is not edited, only ended.
class BusinessDiscountEditorPage extends StatefulWidget {
  const BusinessDiscountEditorPage({super.key, required this.controller});

  final BusinessTradeRulesController controller;

  @override
  State<BusinessDiscountEditorPage> createState() =>
      _BusinessDiscountEditorPageState();
}

class _BusinessDiscountEditorPageState
    extends State<BusinessDiscountEditorPage> {
  final _formKey = GlobalKey<FormState>();
  final _value = TextEditingController();
  bool _isPercent = true;
  String? _itemId;
  DateTime? _lastDay;
  List<AuthoritativeCatalogItem> _items = const [];
  bool _itemsFailed = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  Future<void> _loadItems() async {
    final items = await widget.controller.loadItems();
    if (!mounted) {
      return;
    }
    setState(() {
      _itemsFailed = items == null;
      _items = [
        for (final item in items ?? const <AuthoritativeCatalogItem>[])
          if (item.status == AuthoritativeCatalogItemStatus.active) item,
      ];
    });
  }

  int? get _parsed {
    final value = parseTradeAmount(_value.text);
    return _isPercent && value != null && value > discountPercentMax
        ? null
        : value;
  }

  String? _validate(AppLocalizations l10n) {
    final value = _parsed;
    if (value == null) {
      return _isPercent
          ? l10n.tradeRulesPercentInvalid(discountPercentMax)
          : l10n.tradeRulesAmountInvalid;
    }
    if (!_isPercent) {
      for (final item in _items) {
        if (item.catalogItemId == _itemId && value >= item.unitPriceMinor) {
          return l10n.tradeRulesAmountAbovePrice;
        }
      }
    }
    return null;
  }

  Future<void> _pickLastDay() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _lastDay ?? today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() => _lastDay = picked);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() => _error = null);
    final lastDay = _lastDay;
    final saved = await widget.controller.createDiscount(
      LiveDiscountDraft(
        catalogItemId: _itemId,
        percent: _isPercent ? _parsed : null,
        amountMinor: _isPercent ? null : _parsed,
        // The chosen day still counts: the discount ends at the next midnight.
        endsAt: lastDay == null
            ? null
            : DateTime(lastDay.year, lastDay.month, lastDay.day + 1),
      ),
    );
    if (!mounted) {
      return;
    }
    if (!saved) {
      setState(
        () => _error = widget.controller.failure?.serverCode ==
                'discount_limit_reached'
            ? l10n.tradeRulesDiscountLimit
            : l10n.tradeRulesSaveFailed,
      );
      return;
    }
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(l10n.tradeRulesSaved)));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final lastDay = _lastDay;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tradeRulesAddDiscount)),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(
                    value: true,
                    label: Text(l10n.tradeRulesKindPercent),
                  ),
                  ButtonSegment(
                    value: false,
                    label: Text(l10n.tradeRulesKindAmount),
                  ),
                ],
                selected: {_isPercent},
                onSelectionChanged: (value) =>
                    setState(() => _isPercent = value.first),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                key: const ValueKey('trade-discount-value'),
                controller: _value,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[\d\s]')),
                ],
                decoration: InputDecoration(
                  labelText: _isPercent
                      ? l10n.tradeRulesPercentLabel
                      : l10n.tradeRulesAmountLabel,
                  errorMaxLines: 3,
                ),
                validator: (_) => _validate(l10n),
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String?>(
                key: const ValueKey('trade-discount-item'),
                initialValue: _itemId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.tradeRulesAppliesTo,
                  helperText: _itemsFailed ? l10n.tradeRulesItemsFailed : null,
                  helperMaxLines: 2,
                ),
                items: [
                  DropdownMenuItem(child: Text(l10n.tradeRulesAllItems)),
                  for (final item in _items)
                    DropdownMenuItem(
                      value: item.catalogItemId,
                      child: Text(item.title, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (value) => setState(() => _itemId = value),
              ),
              if (!_isPercent) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _itemId == null
                      ? l10n.tradeRulesAmountWholeOrder
                      : l10n.tradeRulesAmountPerUnit,
                  style: textTheme.bodySmall
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              ListTile(
                key: const ValueKey('trade-discount-last-day'),
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.tradeRulesLastDay),
                subtitle: Text(
                  lastDay == null
                      ? l10n.tradeRulesStateNoEnd
                      : DateFormat.yMMMd(l10n.localeName).format(lastDay),
                ),
                trailing: lastDay == null
                    ? const Icon(Icons.event_outlined)
                    : IconButton(
                        tooltip: l10n.tradeRulesClearLastDay,
                        onPressed: () => setState(() => _lastDay = null),
                        icon: const Icon(Icons.close),
                      ),
                onTap: _pickLastDay,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.tradeRulesNoStacking,
                style: textTheme.bodySmall
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    _error!,
                    style:
                        textTheme.bodySmall?.copyWith(color: colorScheme.error),
                  ),
                ),
              ListenableBuilder(
                listenable: widget.controller,
                builder: (context, _) => FilledButton(
                  key: const ValueKey('trade-discount-save'),
                  onPressed: widget.controller.saving ? null : _save,
                  child: Text(l10n.businessLiveBranchSave),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
