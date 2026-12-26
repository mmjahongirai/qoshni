import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/notifications/account/account_notification_controller.dart';
import 'package:qoshni/routing/route_paths.dart';

/// The bell with the number of unread order updates.
class HomeNotificationsHeaderButton extends StatefulWidget {
  const HomeNotificationsHeaderButton({super.key});

  @override
  State<HomeNotificationsHeaderButton> createState() =>
      _HomeNotificationsHeaderButtonState();
}

class _HomeNotificationsHeaderButtonState
    extends State<HomeNotificationsHeaderButton> {
  final _auth = getIt<AuthController>();
  final _notifications = getIt<AccountNotificationController>();
  late bool _signedIn = _auth.isSignedIn;

  @override
  void initState() {
    super.initState();
    _auth.addListener(_onAuthChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _notifications.load());
  }

  @override
  void dispose() {
    _auth.removeListener(_onAuthChanged);
    super.dispose();
  }

  /// Another person must not see the last one's number.
  void _onAuthChanged() {
    if (_auth.isSignedIn != _signedIn) {
      _signedIn = _auth.isSignedIn;
      _notifications.load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: _notifications,
      builder: (context, _) {
        final count = _notifications.unreadCount;
        return Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          child: IconButton(
            tooltip: l10n.notificationInboxOpenTooltip,
            visualDensity: VisualDensity.compact,
            onPressed: () => context.pushNamed(RouteNames.notificationsInbox),
            icon: const Icon(Icons.notifications_outlined),
          ),
        );
      },
    );
  }
}
