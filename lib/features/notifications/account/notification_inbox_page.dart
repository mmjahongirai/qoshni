import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/staff_invitations_section.dart';
import 'package:qoshni/features/notifications/account/account_notifications_section.dart';
import 'package:qoshni/routing/route_paths.dart';

/// Order updates and staff invitations of the signed-in user.
class NotificationInboxPage extends StatelessWidget {
  const NotificationInboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final auth = getIt<AuthController>();
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(l10n.notificationInboxTitle),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: auth,
          builder: (context, _) {
            if (!auth.isSignedIn) {
              return Center(
                child: AppEmptyState(
                  icon: Icons.notifications_outlined,
                  title: l10n.notificationsSignInTitle,
                  message: l10n.notificationsSignInBody,
                  action: FilledButton(
                    onPressed: () => context.pushNamed(RouteNames.authSignIn),
                    child: Text(l10n.checkoutSignInAction),
                  ),
                ),
              );
            }
            return Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: const [
                    StaffInvitationsSection(),
                    AccountNotificationsSection(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
