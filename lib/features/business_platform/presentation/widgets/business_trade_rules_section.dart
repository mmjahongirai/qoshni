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
int? parseTradeAmount(String text, {int min = 1, int max = tradeAmountMax}) {
  final value = int.tryParse(text.replaceAll(RegExp(r'\s'), ''));
  return value != null && value >= min && value <= max ? value : null;
}

/// Minimum order, delivery and discounts of the linked business.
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

  String _deliveryLabel(AppLocalizations l10n) {
    final fee = _rules.delivery.feeMinor;
    final freeOver = _rules.delivery.freeOverMinor;
    if (fee == null) {
      return l10n.tradeRulesDeliveryOff;
    }
    final perKm = _rules.delivery.perKmMinor;
    final radius = _rules.delivery.radiusM;
    final amount = perKm != null
        ? l10n.tradeRulesDeliveryPerKm(
            tradeAmountLabel(l10n, fee),
            tradeAmountLabel(l10n, perKm),
          )
        : fee == 0
            ? l10n.tradeRulesDeliveryFree
            : tradeAmountLabel(l10n, fee);
    return [
      freeOver == null || (fee == 0 && perKm == null)
          ? amount
          : l10n.tradeRulesDeliveryFreeOver(
              amount,
              tradeAmountLabel(l10n, freeOver),
            ),
      if (radius != null)
        l10n.tradeRulesDeliveryRadius(
          NumberFormat('0.#', l10n.localeName).format(radius / 1000),
        ),
    ].join(' · ');
  }

  Future<void> _edit(Widget dialog) async {
    final changed = await showDialog<bool>(
      context: context,
      builder: (_) => dialog,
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
                    onTap: editable
                        ? () => _edit(_MinimumOrderDialog(controller: _rules))
                        : null,
                  ),
                  ListTile(
                    key: const ValueKey('trade-delivery'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.tradeRulesDeliveryTitle),
                    subtitle: Text(_deliveryLabel(l10n)),
                    trailing: editable ? const Icon(Icons.edit_outlined) : null,
                    onTap: editable
                        ? () => _edit(_DeliveryDialog(controller: _rules))
                        : null,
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

class _DeliveryDialog extends StatefulWidget {
  const _DeliveryDialog({required this.controller});

  final BusinessTradeRulesController controller;

  @override
  State<_DeliveryDialog> createState() => _DeliveryDialogState();
}

class _DeliveryDialogState extends State<_DeliveryDialog> {
  late bool _delivers = widget.controller.delivery.feeMinor != null;
  late final TextEditingController _fee = TextEditingController(
    text: widget.controller.delivery.feeMinor?.toString() ?? '',
  );
  late final TextEditingController _freeOver = TextEditingController(
    text: widget.controller.delivery.freeOverMinor?.toString() ?? '',
  );
  late bool _byDistance = widget.controller.delivery.perKmMinor != null;
  late final TextEditingController _perKm = TextEditingController(
    text: widget.controller.delivery.perKmMinor?.toString() ?? '',
  );
  late final TextEditingController _radius = TextEditingController(
    text: switch (widget.controller.delivery.radiusM) {
      final metres? => (metres / 1000).ceil().toString(),
      null => '',
    },
  );
  String? _perKmError;
  String? _radiusError;
  String? _feeError;
  String? _freeOverError;
  String? _saveError;
  bool _busy = false;

  @override
  void dispose() {
    _fee.dispose();
    _freeOver.dispose();
    _perKm.dispose();
    _radius.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final fee = parseTradeAmount(_fee.text, min: 0);
    final freeOver = parseTradeAmount(_freeOver.text);
    final perKm = parseTradeAmount(_perKm.text, max: deliveryPerKmMax);
    final radius = parseTradeAmount(_radius.text, max: deliveryRadiusKmMax);
    // The fee by distance needs a limit; a flat fee may do without one.
    final radiusMissing =
        radius == null && (_byDistance || _radius.text.trim().isNotEmpty);
    setState(() {
      _saveError = null;
      _feeError = _delivers && fee == null ? l10n.tradeRulesAmountInvalid : null;
      _freeOverError =
          _delivers && _freeOver.text.trim().isNotEmpty && freeOver == null
              ? l10n.tradeRulesAmountInvalid
              : null;
      _perKmError = _delivers && _byDistance && perKm == null
          ? l10n.tradeRulesAmountInvalid
          : null;
      _radiusError = _delivers && radiusMissing
          ? l10n.tradeRulesRadiusInvalid(deliveryRadiusKmMax)
          : null;
    });
    if (_feeError != null ||
        _freeOverError != null ||
        _perKmError != null ||
        _radiusError != null) {
      return;
    }
    setState(() => _busy = true);
    final saved = await widget.controller.saveDelivery(
      _delivers
          ? DeliverySettings(
              feeMinor: fee,
              freeOverMinor: freeOver,
              perKmMinor: _byDistance ? perKm : null,
              radiusM: radius == null ? null : radius * 1000,
            )
          : const DeliverySettings(),
    );
    if (!mounted) {
      return;
    }
    if (saved) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _busy = false;
      _saveError = widget.controller.failure?.serverCode ==
              'branch_location_required'
          ? l10n.tradeRulesBranchPointNeeded
          : l10n.tradeRulesSaveFailed;
    });
  }

  Widget _amountField(
    String key,
    TextEditingController controller,
    String label,
    String help,
    String? error,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: TextField(
        key: ValueKey(key),
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d\s]'))],
        decoration: InputDecoration(
          labelText: label,
          helperText: help,
          helperMaxLines: 3,
          errorText: error,
          errorMaxLines: 3,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final saveError = _saveError;
    return AlertDialog(
      title: Text(l10n.tradeRulesDeliveryTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    key: const ValueKey('trade-delivery-switch'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.tradeRulesDeliveryOffer),
                    value: _delivers,
                    onChanged:
                        _busy ? null : (value) => setState(() => _delivers = value),
                  ),
                  if (_delivers) ...[
                    _amountField(
                      'trade-delivery-fee',
                      _fee,
                      _byDistance
                          ? l10n.tradeRulesDeliveryStartFee
                          : l10n.tradeRulesDeliveryFee,
                      _byDistance
                          ? l10n.tradeRulesDeliveryStartFeeHelp
                          : l10n.tradeRulesDeliveryFeeHelp,
                      _feeError,
                    ),
                    SwitchListTile(
                      key: const ValueKey('trade-delivery-by-distance'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.tradeRulesDeliveryByDistance),
                      value: _byDistance,
                      onChanged: _busy
                          ? null
                          : (value) => setState(() => _byDistance = value),
                    ),
                    if (_byDistance)
                      _amountField(
                        'trade-delivery-per-km',
                        _perKm,
                        l10n.tradeRulesPerKm,
                        l10n.tradeRulesPerKmHelp,
                        _perKmError,
                      ),
                    _amountField(
                      'trade-delivery-radius',
                      _radius,
                      l10n.tradeRulesRadius,
                      _byDistance
                          ? l10n.tradeRulesRadiusHelpDistance
                          : l10n.tradeRulesRadiusHelp,
                      _radiusError,
                    ),
                    _amountField(
                      'trade-delivery-free-over',
                      _freeOver,
                      l10n.tradeRulesDeliveryFreeOverLabel,
                      l10n.tradeRulesDeliveryFreeOverHelp,
                      _freeOverError,
                    ),
                  ],
                ],
              ),
            ),
          ),
          // Outside the scroll, so a refusal is seen on a small screen.
          if (saveError != null)
            Text(
              saveError,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.businessLiveStaffCancel),
        ),
        FilledButton(
          key: const ValueKey('trade-delivery-save'),
          onPressed: _busy ? null : _save,
          child: Text(l10n.businessLiveBranchSave),
        ),
      ],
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
