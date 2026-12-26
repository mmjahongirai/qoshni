import 'dart:async';

import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/primary_navigation_shell.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/location/application/qoshni_saved_places_controller.dart';
import 'package:qoshni/features/location/application/qoshni_search_location_selection_controller.dart';
import 'package:qoshni/features/search/presentation/qoshni_search_nearby_location_bar.dart';
import 'package:qoshni/features/shops/shop_api.dart';
import 'package:qoshni/features/shops/shop_list_controller.dart';
import 'package:qoshni/features/shops/shop_widgets.dart';

/// Finds shops by their own name or by what they sell.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const _typingPause = Duration(milliseconds: 350);

  final _text = TextEditingController();
  final _shops = ShopListController(getIt<ShopApi>().list);
  Timer? _pause;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _text.addListener(_onTextChanged);
    getIt<QoshniSavedPlacesController>().refresh();
  }

  @override
  void dispose() {
    _pause?.cancel();
    _text.dispose();
    _shops.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final query = _text.text.trim();
    if (query == _query) {
      return;
    }
    setState(() => _query = query);
    _pause?.cancel();
    _pause = Timer(_typingPause, _search);
  }

  void _search() {
    _pause?.cancel();
    if (_query.isEmpty) {
      return;
    }
    _shops.load(
      ShopQuery(
        text: _query,
        near: getIt<QoshniSearchLocationSelectionController>().activeLocation,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return PrimaryNavigationShell(
      destination: PrimaryNavDestination.search,
      body: Scaffold(
        appBar: AppBar(
          leading: primaryTabLeading(context),
          title: Text(l10n.searchTitle),
        ),
        body: SafeArea(
          child: ShopPageWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _text,
                  autofocus: true,
                  maxLength: 120,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _search(),
                  decoration: InputDecoration(
                    counterText: '',
                    hintText: l10n.homeSearchHint,
                    prefixIcon: Icon(
                      Icons.search,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: l10n.searchClearQuery,
                            onPressed: _text.clear,
                            icon: const Icon(Icons.close_rounded),
                          ),
                    filled: true,
                  ),
                ),
                const SizedBox(height: 8),
                QoshniSearchNearbyLocationBar(onChanged: _search),
                const SizedBox(height: 12),
                Expanded(
                  child: _query.isEmpty
                      ? SingleChildScrollView(
                          child: AppEmptyState(
                            icon: Icons.manage_search_outlined,
                            title: l10n.searchInitialTitle,
                            message: l10n.searchInitialBody,
                          ),
                        )
                      : ShopList(
                          controller: _shops,
                          emptyIcon: Icons.search_off_outlined,
                          emptyTitle: l10n.searchEmptyTitle,
                          emptyBody: l10n.searchEmptyBody,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
