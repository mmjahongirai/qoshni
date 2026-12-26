import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_branch_controller.dart';
import 'package:qoshni/features/checkout/domain/qoshni_branch_availability.dart';

/// Whether the branch is open and, if not, when it opens. Null without hours.
String? checkoutBranchStatusLabel(
  AppLocalizations l10n,
  QoshniBranchOption branch,
) {
  if (branch.acceptsOrders) {
    return branch.isOpenNow == true ? l10n.checkoutBranchOpen : null;
  }
  return nextOpeningLabel(
    l10n,
    time: branch.nextOpenTime,
    inDays: branch.nextOpenInDays,
    day: branch.nextOpenDay,
  );
}

/// When a closed branch opens. Without [day] it is counted from today.
String nextOpeningLabel(
  AppLocalizations l10n, {
  required String? time,
  required int? inDays,
  DateTime? day,
}) {
  if (time == null || inDays == null) {
    return l10n.checkoutBranchPaused;
  }
  return switch (inDays) {
    0 => l10n.checkoutBranchOpensToday(time),
    1 => l10n.checkoutBranchOpensTomorrow(time),
    _ => l10n.checkoutBranchOpensOn(
        DateFormat.MMMd(l10n.localeName)
            .format(day ?? DateTime.now().add(Duration(days: inDays))),
        time,
      ),
  };
}

/// Why the order cannot be sent yet, or null when it can.
String? checkoutBranchBlocker(
  AppLocalizations l10n,
  QoshniCheckoutBranchController controller,
) {
  if (controller.canOrder || controller.availability == null) {
    return null;
  }
  if (controller.availability!.branches.isEmpty) {
    return l10n.checkoutBranchNoneAvailable;
  }
  if (!controller.availability!.acceptsOrders) {
    return l10n.checkoutBranchAllClosed;
  }
  return controller.needsChoice
      ? l10n.checkoutBranchChoose
      : l10n.checkoutBranchClosed;
}

/// The branches of the business in the cart. Hidden when it has none.
class CheckoutBranchSection extends StatelessWidget {
  const CheckoutBranchSection({super.key, required this.controller});

  final QoshniCheckoutBranchController controller;

  @override
  Widget build(BuildContext context) {
    final branches = controller.availability?.branches ?? const [];
    if (branches.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final selectedId = controller.selected?.branchId;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: AppSurfaceCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.checkoutBranchTitle, style: textTheme.titleSmall),
            for (final branch in branches)
              ListTile(
                key: ValueKey('checkout-branch-${branch.branchId}'),
                contentPadding: EdgeInsets.zero,
                enabled: branch.acceptsOrders,
                selected: branch.branchId == selectedId,
                leading: Icon(
                  branch.branchId == selectedId
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                ),
                title: Text(branch.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      [branch.address, branch.landmark]
                          .whereType<String>()
                          .where((part) => part.isNotEmpty)
                          .join(' · '),
                    ),
                    if (checkoutBranchStatusLabel(l10n, branch)
                        case final status?)
                      Text(
                        status,
                        style: textTheme.bodySmall?.copyWith(
                          color: branch.acceptsOrders
                              ? scheme.primary
                              : scheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
                onTap: () => controller.select(branch.branchId),
              ),
          ],
        ),
      ),
    );
  }
}
