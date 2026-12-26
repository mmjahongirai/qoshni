import 'dart:async';

import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/auth/presentation/delete_account_tile.dart';
import 'package:qoshni/features/legal/legal_page.dart';

/// Knows whether the signed-in person still has to agree to the legal texts.
class ConsentController extends ChangeNotifier {
  ConsentController({
    required this._api,
    required this.auth,
    this.version = legalTextVersion,
  }) {
    if (enabled) {
      auth.addListener(_onAuthChanged);
      _onAuthChanged();
    }
  }

  final JsonApi _api;
  final AuthController auth;

  /// The version of the texts in this app.
  final String version;

  bool get enabled => version.isNotEmpty;

  bool required = false;
  bool saving = false;
  bool failed = false;
  String? _checkedUserId;

  @override
  void dispose() {
    auth.removeListener(_onAuthChanged);
    super.dispose();
  }

  void _onAuthChanged() {
    final userId = auth.isSignedIn ? auth.userId : null;
    if (userId == _checkedUserId) {
      return;
    }
    _checkedUserId = userId;
    _set(required: false);
    if (userId != null) {
      unawaited(_check(userId));
    }
  }

  Future<void> _check(String userId) async {
    try {
      final needed = await _api.send(
        'GET',
        'me/consents',
        // Another version means this app would show the wrong texts.
        (data) =>
            data['required_version'] == version && data['accepted'] == false,
      );
      if (userId == _checkedUserId) {
        _set(required: needed);
      }
    } on ApiFailure {
      // Not worth locking anyone out; the next start asks again.
    }
  }

  Future<void> accept(String language) async {
    if (saving) {
      return;
    }
    final userId = _checkedUserId;
    _set(required: required, saving: true);
    var failure = false;
    try {
      await _api.send<void>(
        'POST',
        'me/consents',
        (_) {},
        body: {'version': version, 'language': language},
      );
    } on ApiFailure catch (error) {
      // 409: the server moved on to texts this app does not have.
      failure = error.statusCode != 409;
    }
    if (userId == _checkedUserId) {
      _set(required: failure, failed: failure);
    }
  }

  void _set({required bool required, bool saving = false, bool failed = false}) {
    this.required = required;
    this.saving = saving;
    this.failed = failed;
    notifyListeners();
  }
}

/// Covers the whole app with the consent page while consent is needed.
class ConsentGate extends StatefulWidget {
  const ConsentGate({
    required this.controller,
    required this.backButton,
    required this.child,
    super.key,
  });

  final ConsentController controller;

  /// The router's, so that the system back button does not move hidden pages.
  final BackButtonDispatcher backButton;
  final Widget child;

  @override
  State<ConsentGate> createState() => _ConsentGateState();
}

class _ConsentGateState extends State<ConsentGate> {
  final _navigator = GlobalKey<NavigatorState>();
  late final _back = widget.backButton.createChildBackButtonDispatcher();
  bool _shown = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
    _shown = widget.controller.required;
    _listenToBack(_shown);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    _listenToBack(false);
    super.dispose();
  }

  void _onChanged() {
    if (_shown == widget.controller.required) {
      return;
    }
    setState(() => _shown = !_shown);
    _listenToBack(_shown);
  }

  void _listenToBack(bool on) {
    if (on) {
      _back
        ..addCallback(_onBack)
        ..takePriority();
    } else {
      _back.removeCallback(_onBack);
    }
  }

  Future<bool> _onBack() async {
    await _navigator.currentState?.maybePop();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Offstage(
          offstage: _shown,
          child: ExcludeFocus(excluding: _shown, child: widget.child),
        ),
        if (_shown)
          Navigator(
            key: _navigator,
            onGenerateRoute: (settings) => MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => ConsentPage(controller: widget.controller),
            ),
          ),
      ],
    );
  }
}

class ConsentPage extends StatelessWidget {
  const ConsentPage({required this.controller, super.key});

  final ConsentController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: responsivePagePadding(context),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: ListenableBuilder(
                listenable: Listenable.merge([controller, controller.auth]),
                builder: (context, _) {
                  final busy = controller.saving || controller.auth.busy;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.consentTitle,
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(l10n.consentBody, style: theme.textTheme.bodyLarge),
                      const SizedBox(height: AppSpacing.sm),
                      LegalLinks(
                        onOpen: (document) => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => LegalPage(document: document),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (controller.failed) ...[
                        Text(
                          l10n.consentFailed,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                      FilledButton(
                        onPressed: busy
                            ? null
                            : () => controller.accept(
                                  Localizations.localeOf(context).languageCode,
                                ),
                        child: Text(l10n.consentAccept),
                      ),
                      TextButton(
                        onPressed: busy ? null : controller.auth.signOut,
                        child: Text(l10n.consentDecline),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      DeleteAccountTile(authController: controller.auth),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
