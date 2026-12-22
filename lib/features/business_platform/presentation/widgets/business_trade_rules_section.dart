import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/business_platform/application/business_trade_rules_controller.dart';
import 'package:qoshni/features/business_platform/domain/trade_rules/trade_rules.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_discount_editor_page.dart';

String tradeAmountLabel(AppLocalizations l10n, int amountMinor) =>
    l10n.tradeRulesAmount(
      NumberFormat.decimalPattern(l10n.localeName).format(amountMinor),
    );

/// Whole so'm typed by a person: spaces are fine, anything else is not.
int? parseTradeAmount(String text) {
  final value = int.tryParse(text.replaceAll(RegExp(r'\s'), ''));
  return value != null && value >= 1 && value <= tradeAmountMax ? value : null;
}

/// Minimum order and discounts of the linked business.
class BusinessTradeRulesSection extends StatefulWidget {
  const BusinessTradeRulesSection({super.key, this.controller});

  final BusinessTradeRulesController? controller;

  @override
  State<BusinessTradeRulesSection> createState() =>
      _BusinessTradeRulesSectionState();
}

class _BusinessTradeRulesSectionState extends State<BusinessTradeRulesSection> {
  late final BusinessTradeRulesController _rules;
  String? _watchedBusinessId;

  @override
  void initState() {
    super.initState();
    _rules = widget.controller ?? getIt<BusinessTradeRulesController>();
    _rules.branches.addListener(_onBusinessChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onBusinessChanged());
  }

  @override
  void dispose() {
    _rules.branches.removeListener(_onBusinessChanged);
    super.dispose();
  }

  void _onBusinessChanged() {
    final id = _rules.isAvailable ? _rules.branches.business?.businessId : null;
    if (id == _watchedBusinessId) {
      return;
    }
    _watchedBusinessId = id;
    _rules.load();
  }

  Future<void> _editMinimum() async {
    final changed = await showDialog<bool>(
      context: context,
      builder: (_) => _MinimumOrderDialog(controller: _rules),
    );
    if (changed == true && mounted) {
      _say(AppLocalizations.of(context).tradeRulesSaved);
    }
  }

  void _say(String message) {
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _end(LiveDiscount discount) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.tradeRulesEndTitle),
        content: Text(l10n.tradeRulesEndBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.businessLiveStaffCancel),
          ),
          FilledButton(
            key: const ValueKey('trade-discount-end-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.tradeRulesEnd),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    final done = await _rules.endDiscount(discount.discountId);
    if (mounted) {
      _say(done ? l10n.tradeRulesEnded : l10n.tradeRulesSaveFailed);
    }
  }

  String _subtitle(AppLocalizations l10n, LiveDiscount discount) {
    final date = DateFormat.MMMd(l10n.localeName).add_Hm();
    final endsAt = discount.endsAt;
    return switch (discount.state) {
      LiveDiscountState.ended => l10n.tradeRulesStateEnded,
      LiveDiscountState.scheduled =>
        l10n.tradeRulesStateFrom(date.format(discount.startsAt)),
      LiveDiscountState.running => endsAt == null
          ? l10n.tradeRulesStateNoEnd
          : l10n.tradeRulesStateUntil(date.format(endsAt)),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: Listenable.merge([_rules, _rules.branches]),
      builder: (context, _) {
        if (!_rules.isAvailable) {
          return const SizedBox.shrink();
        }
        final minimum = _rules.minimumOrder;
        final editable = _rules.canEdit && !_rules.saving;
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.sell_outlined, color: colorScheme.primary),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.tradeRulesTitle,
                        style: textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    IconButton(
                      key: const ValueKey('trade-rules-refresh'),
                      tooltip: l10n.tradeRulesRefresh,
                      onPressed: _rules.loading ? null : _rules.load,
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                if (_rules.loading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.md),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (!_rules.loaded)
                  Text(
                    l10n.tradeRulesLoadFailed,
                    style: textTheme.bodySmall
                        ?.copyWith(color: colorScheme.error),
                  )
                else ...[
                  ListTile(
                    key: const ValueKey('trade-minimum-order'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.tradeRulesMinimumTitle),
                    subtitle: Text(
                      minimum == null
                          ? l10n.tradeRulesMinimumNone
                          : tradeAmountLabel(l10n, minimum),
                    ),
                    trailing: editable ? const Icon(Icons.edit_outlined) : null,
                    onTap: editable ? _editMinimum : null,
                  ),
                  Text(l10n.tradeRulesDiscounts, style: textTheme.labelLarge),
                  if (_rules.discounts.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: Text(
                        l10n.tradeRulesNoDiscounts,
                        style: textTheme.bodySmall,
                      ),
                    ),
                  for (final discount in _rules.discounts)
                    ListTile(
                      key: ValueKey('trade-discount-${discount.discountId}'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${discount.percent != null ? '${discount.percent}%' : tradeAmountLabel(l10n, discount.amountMinor ?? 0)}'
                        ' · ${discount.catalogItemId == null ? l10n.tradeRulesAllItems : discount.itemTitle ?? '—'}',
                      ),
                      subtitle: Text(_subtitle(l10n, discount)),
                      trailing: discount.state == LiveDiscountState.ended ||
                              !editable
                          ? null
                          : TextButton(
                              key: ValueKey(
                                'trade-discount-end-${discount.discountId}',
                              ),
                              onPressed: () => _end(discount),
                              child: Text(l10n.tradeRulesEnd),
                            ),
                    ),
                  if (_rules.canEdit)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        key: const ValueKey('trade-discount-add'),
                        onPressed: _rules.saving
                            ? null
                            : () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => BusinessDiscountEditorPage(
                                      controller: _rules,
                                    ),
                                  ),
                                ),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.tradeRulesAddDiscount),
                      ),
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MinimumOrderDialog extends StatefulWidget {
  const _MinimumOrderDialog({required this.controller});

  final BusinessTradeRulesController controller;

  @override
  State<_MinimumOrderDialog> createState() => _MinimumOrderDialogState();
}

class _MinimumOrderDialogState extends State<_MinimumOrderDialog> {
  late final TextEditingController _amount = TextEditingController(
    text: widget.controller.minimumOrder?.toString() ?? '',
  );
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final text = _amount.text.trim();
    final value = parseTradeAmount(text);
    if (text.isNotEmpty && value == null) {
      setState(() => _error = l10n.tradeRulesAmountInvalid);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final saved = await widget.controller.saveMinimumOrder(value);
    if (!mounted) {
      return;
    }
    if (saved) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _busy = false;
      _error = l10n.tradeRulesSaveFailed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.tradeRulesMinimumTitle),
      content: TextField(
        key: const ValueKey('trade-minimum-field'),
        controller: _amount,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d\s]'))],
        decoration: InputDecoration(
          labelText: l10n.tradeRulesAmountLabel,
          helperText: l10n.tradeRulesMinimumHelp,
          helperMaxLines: 3,
          errorText: _error,
          errorMaxLines: 3,
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.businessLiveStaffCancel),
        ),
        FilledButton(
          key: const ValueKey('trade-minimum-save'),
          onPressed: _busy ? null : _save,
          child: Text(l10n.businessLiveBranchSave),
        ),
      ],
    );
  }
}
