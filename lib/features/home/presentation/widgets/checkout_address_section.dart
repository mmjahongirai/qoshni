import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/features/location/application/qoshni_saved_places_controller.dart';
import 'package:qoshni/features/location/domain/qoshni_saved_place.dart';
import 'package:qoshni/features/location/presentation/address_editor_page.dart';
import 'package:qoshni/features/location/presentation/address_text.dart';

/// The buyer's saved addresses; one is chosen for the order.
class CheckoutAddressSection extends StatelessWidget {
  const CheckoutAddressSection({super.key, required this.controller});

  final QoshniSavedPlacesController controller;

  void _open(BuildContext context, [QoshniSavedPlace? place]) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AddressEditorPage(controller: controller, place: place),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final loading = controller.phase == QoshniSavedPlacesPhase.loading;
    final failed = controller.phase == QoshniSavedPlacesPhase.error;
    final selectedId = controller.selected?.id;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: AppSurfaceCard(
        child: Column(
          key: const ValueKey('checkout-address'),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.checkoutAddressTitle, style: textTheme.titleSmall),
            if (!controller.canUseRemote)
              Text(l10n.checkoutAddressSignIn, style: textTheme.bodySmall)
            else ...[
              if (loading && controller.places.isEmpty)
                const LinearProgressIndicator(),
              if (failed)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.checkoutAddressLoadFailed,
                        style: textTheme.bodySmall
                            ?.copyWith(color: scheme.error),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.myOrdersRefresh,
                      onPressed: controller.refresh,
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
              for (final place in controller.places)
                ListTile(
                  key: ValueKey('checkout-address-${place.id}'),
                  contentPadding: EdgeInsets.zero,
                  selected: place.id == selectedId,
                  leading: Icon(
                    place.id == selectedId
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                  ),
                  title: Text(place.label),
                  subtitle: switch (addressText(
                    l10n,
                    place.address,
                    description: place.addressDescription,
                  )) {
                    final text? => Text(text),
                    null => null,
                  },
                  trailing: IconButton(
                    tooltip: l10n.addressEditTitle,
                    onPressed: () => _open(context, place),
                    icon: const Icon(Icons.edit_outlined),
                  ),
                  onTap: () => controller.select(place.id),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  key: const ValueKey('checkout-address-add'),
                  onPressed: () => _open(context),
                  icon: const Icon(Icons.add_location_alt_outlined),
                  label: Text(l10n.addressNewTitle),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
