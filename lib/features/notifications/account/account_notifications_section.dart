import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/notifications/account/account_notification.dart';
import 'package:qoshni/features/notifications/account/account_notification_controller.dart';

/// Real order updates from the server, shown above the demo inbox.
///
/// Hidden when nobody is signed in. Tapping an unread row marks it read.
class AccountNotificationsSection extends StatefulWidget {
  const AccountNotificationsSection({super.key, this.controller});

  final AccountNotificationController? controller;

  @override
  State<AccountNotificationsSection> createState() =>
      _AccountNotificationsSectionState();
}

class _AccountNotificationsSectionState
    extends State<AccountNotificationsSection> {
  AccountNotificationController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ??
        (getIt.isRegistered<AccountNotificationController>()
            ? getIt<AccountNotificationController>()
            : null);
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller?.load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final controller = _controller;
    if (controller == null) {
      return const SizedBox.shrink();
    }
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (!controller.isSignedIn) {
          return const SizedBox.shrink();
        }
        final items = controller.notifications;
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.notifications_active_outlined,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        controller.unreadCount > 0
                            ? '${l10n.accountNotificationsTitle} (${controller.unreadCount})'
                            : l10n.accountNotificationsTitle,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      key: const ValueKey('account-notifications-refresh'),
                      tooltip: l10n.accountNotificationsRefresh,
                      onPressed: controller.loading ? null : controller.load,
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                if (controller.failed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Text(
                      l10n.accountNotificationsLoadFailed,
                      style:
                          textTheme.bodySmall?.copyWith(color: colorScheme.error),
                    ),
                  ),
                if (controller.loading && items.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.md),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (items.isEmpty && !controller.failed)
                  Text(l10n.accountNotificationsEmpty, style: textTheme.bodyMedium)
                else
                  for (final item in items)
                    _NotificationRow(
                      item: item,
                      onTap: () => controller.markRead(item.id),
                    ),
                if (controller.unreadCount > 0)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      key: const ValueKey('account-notifications-read-all'),
                      onPressed: controller.markAllRead,
                      child: Text(l10n.accountNotificationsMarkAllRead),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

String accountNotificationTitle(
  AppLocalizations l10n,
  AccountNotificationKind kind,
) =>
    switch (kind) {
      AccountNotificationKind.orderPlaced => l10n.accountNotificationOrderPlaced,
      AccountNotificationKind.orderCancelled =>
        l10n.accountNotificationOrderCancelled,
      AccountNotificationKind.orderAccepted =>
        l10n.accountNotificationOrderAccepted,
      AccountNotificationKind.orderRejected =>
        l10n.accountNotificationOrderRejected,
      AccountNotificationKind.orderExpired =>
        l10n.accountNotificationOrderExpired,
      AccountNotificationKind.orderReady => l10n.accountNotificationOrderReady,
      AccountNotificationKind.orderOutForDelivery =>
        l10n.accountNotificationOrderOut,
      AccountNotificationKind.orderFulfilled =>
        l10n.accountNotificationOrderFulfilled,
      AccountNotificationKind.reviewReceived =>
        l10n.accountNotificationReviewReceived,
      AccountNotificationKind.reviewReplied =>
        l10n.accountNotificationReviewReplied,
      AccountNotificationKind.supportAnswered =>
        l10n.accountNotificationSupportAnswered,
      AccountNotificationKind.unknown => l10n.accountNotificationOrderUpdated,
    };

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({required this.item, required this.onTap});

  final AccountNotification item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final store = (item.businessTitle?.trim().isNotEmpty ?? false)
        ? item.businessTitle!.trim()
        : l10n.accountNotificationStoreFallback;
    final total = item.totalMinor;
    final body = item.kind == AccountNotificationKind.supportAnswered
        ? l10n.accountNotificationSupportBody
        : total == null
        ? store
        : l10n.accountNotificationBody(
            store,
            NumberFormat.decimalPattern(l10n.localeName).format(total),
          );
    final time =
        DateFormat.MMMd(l10n.localeName).add_Hm().format(item.createdAt);

    return InkWell(
      key: ValueKey('account-notification-${item.id}'),
      borderRadius: BorderRadius.circular(12),
      onTap: item.isUnread ? onTap : null,
      child: Container(
        margin: const EdgeInsets.only(top: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: item.isUnread ? colorScheme.primary : colorScheme.outlineVariant,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (item.isUnread) ...[
                  Icon(Icons.circle, size: 8, color: colorScheme.primary),
                  const SizedBox(width: 6),
                ],
                Expanded(
                  child: Text(
                    accountNotificationTitle(l10n, item.kind),
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight:
                          item.isUnread ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
                Text(time, style: textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 4),
            Text(body, style: textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
