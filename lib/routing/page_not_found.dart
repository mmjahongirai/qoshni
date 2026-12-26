import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/routing/route_paths.dart';

/// Shown for an address the app does not have, such as an old link.
class PageNotFound extends StatelessWidget {
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: AppEmptyState(
            icon: Icons.link_off_rounded,
            title: l10n.pageNotFoundTitle,
            message: l10n.pageNotFoundBody,
            action: FilledButton(
              onPressed: () => context.go(RoutePaths.home),
              child: Text(l10n.pageNotFoundAction),
            ),
          ),
        ),
      ),
    );
  }
}
