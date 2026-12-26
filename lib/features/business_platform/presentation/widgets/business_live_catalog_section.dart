import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/business_platform/application/business_live_catalog_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_inventory_panel.dart';

/// The chosen photo's bytes, or null when nothing was chosen.
typedef CatalogPhotoPicker = Future<Uint8List?> Function();

Future<Uint8List?> _pickPhoto() async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.image,
    withData: true,
  );
  return result?.files.firstOrNull?.bytes;
}

/// Owner catalog management for the verified onboarding application.
///
/// Archive can return to active or inactive because the catalog status API
/// accepts every [AuthoritativeCatalogItemStatus] and does not treat archive
/// as terminal. Live stock for each item is loaded separately.
class BusinessLiveCatalogSection extends StatefulWidget {
  const BusinessLiveCatalogSection({
    super.key,
    this.catalog,
    this.pickPhoto = _pickPhoto,
  });

  final BusinessLiveCatalogController? catalog;
  final CatalogPhotoPicker pickPhoto;

  @override
  State<BusinessLiveCatalogSection> createState() =>
      _BusinessLiveCatalogSectionState();
}

class _BusinessLiveCatalogSectionState
    extends State<BusinessLiveCatalogSection> {
  late final BusinessLiveCatalogController _catalog;

  @override
  void initState() {
    super.initState();
    _catalog = widget.catalog ?? getIt<BusinessLiveCatalogController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _catalog.open();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: Listenable.merge([_catalog, _catalog.integration]),
      builder: (context, _) {
        if (!_catalog.isAllowed) {
          return const SizedBox.shrink();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.businessLiveCatalogSectionTitle,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (_catalog.loading)
              const _CatalogSkeleton()
            else if (_catalog.listFailed)
              _CatalogMessage(
                messageKey: const Key('live-catalog-error'),
                message: _failureMessage(l10n, _catalog.failure),
              )
            else if (!_catalog.integration.isLiveCatalogReady)
              _CatalogMessage(
                messageKey: const Key('live-catalog-closed'),
                message: l10n.businessLiveCatalogClosed,
              )
            else ...[
              if (_catalog.failure != null) ...[
                _CatalogMessage(
                  messageKey: const Key('live-catalog-error'),
                  message: _failureMessage(l10n, _catalog.failure),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              if (_catalog.items.isEmpty)
                _CatalogMessage(
                  messageKey: const Key('live-catalog-empty'),
                  message: l10n.businessLiveCatalogEmptyBody,
                  title: l10n.businessLiveCatalogEmptyTitle,
                )
              else
                for (final item in _catalog.items) ...[
                  _CatalogItemCard(
                    catalog: _catalog,
                    item: item,
                    pickPhoto: widget.pickPhoto,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              const SizedBox(height: AppSpacing.xs),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton.icon(
                  key: const Key('live-catalog-add'),
                  onPressed: _catalog.saving
                      ? null
                      : () => _showCreateDialog(context, _catalog),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.businessLiveCatalogAddItem),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _CatalogSkeleton extends StatelessWidget {
  const _CatalogSkeleton();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Column(
      key: const Key('live-catalog-loading'),
      children: [
        for (var index = 0; index < 3; index++) ...[
          Container(
            height: 88,
            decoration: BoxDecoration(
              color: color,
              borderRadius: AppRadius.lgAll,
            ),
          ),
          if (index < 2) const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}

class _CatalogMessage extends StatelessWidget {
  const _CatalogMessage({
    required this.messageKey,
    required this.message,
    this.title,
  });

  final Key messageKey;
  final String message;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return AppSurfaceCard(
      child: Column(
        key: messageKey,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          Text(
            message,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _CatalogItemCard extends StatelessWidget {
  const _CatalogItemCard({
    required this.catalog,
    required this.item,
    required this.pickPhoto,
  });

  final BusinessLiveCatalogController catalog;
  final AuthoritativeCatalogItem item;
  final CatalogPhotoPicker pickPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            _kindLabel(l10n, item.offeringKind),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${formatCatalogAmount(item.unitPriceMinor)} ${item.currencyCode}',
            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            l10n.businessLiveCatalogCurrency(item.currencyCode),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            l10n.businessLiveCatalogRevision(item.pricingRevision),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            l10n.businessLiveCatalogStableId(item.catalogItemStableId),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _CatalogPhotos(catalog: catalog, item: item, pickPhoto: pickPhoto),
          const SizedBox(height: AppSpacing.sm),
          _CategoryField(
            key: Key('live-catalog-category-${item.catalogItemId}'),
            categories: catalog.categories,
            value: item.categoryId,
            onChanged: catalog.saving
                ? null
                : (categoryId) {
                    if (categoryId != item.categoryId) {
                      catalog.updateCategory(
                        catalogItemId: item.catalogItemId,
                        categoryId: categoryId,
                      );
                    }
                  },
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.businessLiveCatalogStatusLabel,
            style: textTheme.labelMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final status in AuthoritativeCatalogItemStatus.values)
                ChoiceChip(
                  key: Key(
                    'live-catalog-status-${item.catalogItemId}-${status.wireValue}',
                  ),
                  label: Text(_statusLabel(l10n, status)),
                  selected: item.status == status,
                  onSelected: catalog.saving
                      ? null
                      : (selected) {
                          if (!selected || item.status == status) {
                            return;
                          }
                          catalog.updateStatus(
                            catalogItemId: item.catalogItemId,
                            status: status,
                          );
                        },
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (item.description.isNotEmpty)
            Text(
              item.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          Wrap(
            children: [
              TextButton(
                key: Key('live-catalog-text-${item.catalogItemId}'),
                onPressed: catalog.saving
                    ? null
                    : () => showDialog<void>(
                          context: context,
                          builder: (_) =>
                              _TextDialog(catalog: catalog, item: item),
                        ),
                child: Text(l10n.businessLiveCatalogEditText),
              ),
              TextButton(
                key: Key('live-catalog-price-${item.catalogItemId}'),
                onPressed: catalog.saving
                    ? null
                    : () => _showPriceDialog(context, catalog, item),
                child: Text(l10n.businessLiveCatalogChangePrice),
              ),
            ],
          ),
          BusinessLiveInventoryPanel(
            integration: catalog.integration,
            catalogItemId: item.catalogItemId,
          ),
        ],
      ),
    );
  }
}

class _CatalogPhotos extends StatelessWidget {
  const _CatalogPhotos({
    required this.catalog,
    required this.item,
    required this.pickPhoto,
  });

  static const double _size = 88;

  final BusinessLiveCatalogController catalog;
  final AuthoritativeCatalogItem item;
  final CatalogPhotoPicker pickPhoto;

  Future<void> _add(BuildContext context) async {
    final bytes = await pickPhoto();
    if (bytes == null) {
      return;
    }
    await catalog.addImage(catalogItemId: item.catalogItemId, bytes: bytes);
    if (context.mounted) {
      _showFailure(context);
    }
  }

  Future<void> _remove(BuildContext context, LiveCatalogImage image) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.businessLiveCatalogPhotoRemoveTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.businessLiveCatalogCancel),
          ),
          FilledButton(
            key: const Key('live-catalog-photo-remove-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.businessLiveCatalogPhotoRemove),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    await catalog.removeImage(
      catalogItemId: item.catalogItemId,
      mediaId: image.mediaId,
    );
    if (context.mounted) {
      _showFailure(context);
    }
  }

  /// The list's own message can be far above this card.
  void _showFailure(BuildContext context) {
    final failure = catalog.failure;
    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_failureMessage(AppLocalizations.of(context), failure)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (item.images.isNotEmpty) ...[
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final (index, image) in item.images.indexed)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: AppRadius.lgAll,
                      child: Image.network(
                        image.thumbnailUrl,
                        key: Key('live-catalog-photo-${image.mediaId}'),
                        width: _size,
                        height: _size,
                        fit: BoxFit.cover,
                        semanticLabel: l10n.businessLiveCatalogPhotoLabel(
                          item.title,
                          index + 1,
                        ),
                        errorBuilder: (_, _, _) => Container(
                          width: _size,
                          height: _size,
                          color: colorScheme.surfaceContainerHighest,
                          child: Icon(
                            Icons.broken_image_outlined,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton.filledTonal(
                        key: Key('live-catalog-photo-remove-${image.mediaId}'),
                        tooltip: l10n.businessLiveCatalogPhotoRemove,
                        iconSize: 18,
                        onPressed: catalog.saving
                            ? null
                            : () => _remove(context, image),
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        if (item.images.length < liveCatalogMaxImages)
          OutlinedButton.icon(
            key: Key('live-catalog-photo-add-${item.catalogItemId}'),
            onPressed: catalog.saving ? null : () => _add(context),
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: Text(l10n.businessLiveCatalogPhotoAdd),
          ),
      ],
    );
  }
}

/// Chooses a platform category, or none.
class _CategoryField extends StatelessWidget {
  const _CategoryField({
    super.key,
    required this.categories,
    required this.value,
    required this.onChanged,
  });

  final List<LiveCatalogCategory>? categories;
  final String? value;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tree = categories;
    if (tree == null) {
      return Text(
        l10n.businessLiveCatalogCategoriesFailed,
        style: Theme.of(context).textTheme.bodySmall,
      );
    }
    if (tree.isEmpty) {
      return const SizedBox.shrink();
    }
    final language = Localizations.localeOf(context).languageCode;
    final options = [
      for (final top in tree) ...[
        (top.categoryId, top.name(language), false),
        for (final child in top.children)
          (child.categoryId, child.name(language), true),
      ],
    ];
    return InputDecorator(
      decoration: InputDecoration(labelText: l10n.businessLiveCatalogCategory),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String?>(
          isExpanded: true,
          isDense: true,
          value: options.any((option) => option.$1 == value) ? value : null,
          onChanged: onChanged,
          selectedItemBuilder: (_) => [
            Text(l10n.businessLiveCatalogCategoryNone),
            for (final (_, name, _) in options)
              Text(name, overflow: TextOverflow.ellipsis),
          ],
          items: [
            DropdownMenuItem(
              child: Text(l10n.businessLiveCatalogCategoryNone),
            ),
            for (final (id, name, isChild) in options)
              DropdownMenuItem(
                value: id,
                child: Padding(
                  padding: EdgeInsets.only(left: isChild ? AppSpacing.md : 0),
                  child: Text(name),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CreateCatalogItemDialog extends StatefulWidget {
  const _CreateCatalogItemDialog({required this.catalog});

  final BusinessLiveCatalogController catalog;

  @override
  State<_CreateCatalogItemDialog> createState() =>
      _CreateCatalogItemDialogState();
}

class _CreateCatalogItemDialogState extends State<_CreateCatalogItemDialog> {
  final _stableId = TextEditingController();
  final _title = TextEditingController();
  final _price = TextEditingController();
  AuthoritativeOfferingKind _kind = AuthoritativeOfferingKind.product;
  String? _categoryId;
  String? _error;

  @override
  void dispose() {
    _stableId.dispose();
    _title.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final stableId = _stableId.text.trim();
    final title = _title.text.trim();
    final price = int.tryParse(_price.text);
    if (stableId.isEmpty || title.isEmpty) {
      setState(() => _error = l10n.businessLiveCatalogFieldRequired);
      return;
    }
    if (stableId.length > liveCatalogStableIdMaxLength ||
        title.length > liveCatalogTitleMaxLength) {
      setState(() => _error = l10n.businessLiveCatalogFieldTooLong);
      return;
    }
    if (price == null || price < 0 || price > liveCatalogMaxUnitPriceMinor) {
      setState(() => _error = l10n.businessLiveCatalogPriceInvalid);
      return;
    }
    final saved = await widget.catalog.createItem(
      catalogItemStableId: stableId,
      offeringKind: _kind,
      title: title,
      unitPriceMinor: price,
      categoryId: _categoryId,
    );
    if (!mounted) {
      return;
    }
    if (saved) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _error = _failureMessage(l10n, widget.catalog.failure);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: widget.catalog,
      builder: (context, _) => AlertDialog(
        title: Text(l10n.businessLiveCatalogAddItem),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                key: const Key('live-catalog-stable-id'),
                controller: _stableId,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveCatalogFieldStableId,
                ),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(
                    liveCatalogStableIdMaxLength,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<AuthoritativeOfferingKind>(
                key: const Key('live-catalog-kind'),
                initialValue: _kind,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveCatalogFieldKind,
                ),
                items: [
                  for (final kind in AuthoritativeOfferingKind.values)
                    DropdownMenuItem(
                      value: kind,
                      child: Text(_kindLabel(l10n, kind)),
                    ),
                ],
                onChanged: (kind) {
                  if (kind != null) {
                    setState(() => _kind = kind);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              _CategoryField(
                key: const Key('live-catalog-new-category'),
                categories: widget.catalog.categories,
                value: _categoryId,
                onChanged: (id) => setState(() => _categoryId = id),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                key: const Key('live-catalog-title'),
                controller: _title,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveCatalogFieldTitle,
                ),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(liveCatalogTitleMaxLength),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                key: const Key('live-catalog-price-field'),
                controller: _price,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveCatalogFieldPrice,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _error!,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.businessLiveCatalogCancel),
          ),
          FilledButton(
            key: const Key('live-catalog-save'),
            onPressed: widget.catalog.saving ? null : _save,
            child: Text(l10n.businessLiveCatalogSave),
          ),
        ],
      ),
    );
  }
}

class _TextDialog extends StatefulWidget {
  const _TextDialog({required this.catalog, required this.item});

  final BusinessLiveCatalogController catalog;
  final AuthoritativeCatalogItem item;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  late final _title = TextEditingController(text: widget.item.title);
  late final _description =
      TextEditingController(text: widget.item.description);
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (_title.text.trim().isEmpty) {
      setState(() => _error = l10n.businessLiveCatalogFieldRequired);
      return;
    }
    final saved = await widget.catalog.updateText(
      catalogItemId: widget.item.catalogItemId,
      title: _title.text,
      description: _description.text,
    );
    if (!mounted) {
      return;
    }
    if (saved) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _error = _failureMessage(l10n, widget.catalog.failure));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: widget.catalog,
      builder: (context, _) => AlertDialog(
        title: Text(l10n.businessLiveCatalogEditText),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                key: const Key('live-catalog-text-title'),
                controller: _title,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveCatalogFieldTitle,
                ),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(liveCatalogTitleMaxLength),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                key: const Key('live-catalog-text-description'),
                controller: _description,
                minLines: 3,
                maxLines: 8,
                maxLength: liveCatalogDescriptionMaxLength,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveCatalogFieldDescription,
                  helperText: l10n.businessLiveCatalogDescriptionHint,
                  helperMaxLines: 3,
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _error!,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.error),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.businessLiveCatalogCancel),
          ),
          FilledButton(
            key: const Key('live-catalog-save'),
            onPressed: widget.catalog.saving ? null : _save,
            child: Text(l10n.businessLiveCatalogSave),
          ),
        ],
      ),
    );
  }
}

class _PriceDialog extends StatefulWidget {
  const _PriceDialog({required this.catalog, required this.item});

  final BusinessLiveCatalogController catalog;
  final AuthoritativeCatalogItem item;

  @override
  State<_PriceDialog> createState() => _PriceDialogState();
}

class _PriceDialogState extends State<_PriceDialog> {
  late final TextEditingController _price = TextEditingController(
    text: widget.item.unitPriceMinor.toString(),
  );
  String? _error;

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final price = int.tryParse(_price.text);
    if (price == null || price < 0 || price > liveCatalogMaxUnitPriceMinor) {
      setState(() => _error = l10n.businessLiveCatalogPriceInvalid);
      return;
    }
    final saved = await widget.catalog.updatePrice(
      catalogItemId: widget.item.catalogItemId,
      unitPriceMinor: price,
    );
    if (!mounted) {
      return;
    }
    if (saved) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _error = _failureMessage(l10n, widget.catalog.failure);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: widget.catalog,
      builder: (context, _) => AlertDialog(
        title: Text(l10n.businessLiveCatalogChangePrice),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.businessLiveCatalogRevision(widget.item.pricingRevision)),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              key: const Key('live-catalog-price-field'),
              controller: _price,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: l10n.businessLiveCatalogFieldPrice,
              ),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                _error!,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.businessLiveCatalogCancel),
          ),
          FilledButton(
            key: const Key('live-catalog-save'),
            onPressed: widget.catalog.saving ? null : _save,
            child: Text(l10n.businessLiveCatalogSave),
          ),
        ],
      ),
    );
  }
}

Future<void> _showCreateDialog(
  BuildContext context,
  BusinessLiveCatalogController catalog,
) {
  return showDialog<void>(
    context: context,
    builder: (context) => _CreateCatalogItemDialog(catalog: catalog),
  );
}

Future<void> _showPriceDialog(
  BuildContext context,
  BusinessLiveCatalogController catalog,
  AuthoritativeCatalogItem item,
) {
  return showDialog<void>(
    context: context,
    builder: (context) => _PriceDialog(catalog: catalog, item: item),
  );
}

String formatCatalogAmount(int amount) {
  final digits = amount.abs().toString();
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) {
      buffer.write(' ');
    }
    buffer.write(digits[index]);
  }
  return amount < 0 ? '-${buffer.toString()}' : buffer.toString();
}

String _kindLabel(AppLocalizations l10n, AuthoritativeOfferingKind kind) {
  return switch (kind) {
    AuthoritativeOfferingKind.product => l10n.businessLiveCatalogKindProduct,
    AuthoritativeOfferingKind.service => l10n.businessLiveCatalogKindService,
  };
}

String _statusLabel(
  AppLocalizations l10n,
  AuthoritativeCatalogItemStatus status,
) {
  return switch (status) {
    AuthoritativeCatalogItemStatus.active =>
      l10n.businessLiveCatalogStatusActive,
    AuthoritativeCatalogItemStatus.inactive =>
      l10n.businessLiveCatalogStatusInactive,
    AuthoritativeCatalogItemStatus.archived =>
      l10n.businessLiveCatalogStatusArchived,
  };
}

String _failureMessage(
  AppLocalizations l10n,
  AuthoritativeCatalogFailure? failure,
) {
  final ownMessage = switch (failure?.serverCode) {
    'image_invalid' => l10n.businessLiveCatalogPhotoInvalid,
    'image_too_large' => l10n.businessLiveCatalogPhotoTooLarge,
    'image_limit_reached' =>
      l10n.businessLiveCatalogPhotoLimit(liveCatalogMaxImages),
    'image_storage_unavailable' => l10n.businessLiveCatalogPhotoUnavailable,
    'prohibited_goods' => l10n.businessLiveCatalogProhibited,
    _ => null,
  };
  if (ownMessage != null) {
    return ownMessage;
  }
  return switch (failure?.code) {
    AuthoritativeCatalogErrorCode.authenticationRequired =>
      l10n.businessLiveCatalogErrorSession,
    AuthoritativeCatalogErrorCode.forbidden =>
      l10n.businessLiveCatalogErrorForbidden,
    AuthoritativeCatalogErrorCode.notFound =>
      l10n.businessLiveCatalogErrorNotFound,
    AuthoritativeCatalogErrorCode.conflict =>
      l10n.businessLiveCatalogErrorConflict(failure?.serverCode ?? 'conflict'),
    AuthoritativeCatalogErrorCode.catalogUnavailable =>
      l10n.businessLiveCatalogErrorUnavailable,
    AuthoritativeCatalogErrorCode.invalidApplicationId =>
      l10n.businessLiveCatalogErrorInvalidApplication,
    _ => l10n.businessLiveCatalogErrorGeneric,
  };
}
