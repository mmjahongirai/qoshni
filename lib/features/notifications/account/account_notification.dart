/// What happened, as sent by the server.
enum AccountNotificationKind {
  orderPlaced('order_placed'),
  orderCancelled('order_cancelled'),
  orderAccepted('order_accepted'),
  orderRejected('order_rejected'),
  orderExpired('order_expired'),
  orderReady('order_ready'),
  orderOutForDelivery('order_out_for_delivery'),
  orderFulfilled('order_fulfilled'),
  reviewReceived('review_received'),
  reviewReplied('review_replied'),
  supportAnswered('support_answered'),
  unknown('');

  const AccountNotificationKind(this.wire);

  final String wire;

  static AccountNotificationKind fromWire(String? value) {
    for (final kind in values) {
      if (kind != unknown && kind.wire == value) {
        return kind;
      }
    }
    return unknown;
  }
}

/// A notification stored on the server for the signed-in user.
///
/// It carries facts, not finished text, so the app words it in the reader's
/// language.
class AccountNotification {
  const AccountNotification({
    required this.id,
    required this.kind,
    required this.createdAt,
    this.orderId,
    this.businessTitle,
    this.totalMinor,
    this.currencyCode,
    this.readAt,
  });

  factory AccountNotification.fromJson(Map<String, dynamic> json) {
    final readAt = json['read_at'] as String?;
    return AccountNotification(
      id: json['notification_id'] as String,
      kind: AccountNotificationKind.fromWire(json['kind'] as String?),
      createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
      orderId: json['order_id'] as String?,
      businessTitle: json['business_title'] as String?,
      totalMinor: (json['total_minor'] as num?)?.toInt(),
      currencyCode: json['currency_code'] as String?,
      readAt: readAt == null ? null : DateTime.parse(readAt).toLocal(),
    );
  }

  final String id;
  final AccountNotificationKind kind;
  final DateTime createdAt;
  final String? orderId;
  final String? businessTitle;
  final int? totalMinor;
  final String? currencyCode;
  final DateTime? readAt;

  bool get isUnread => readAt == null;

  AccountNotification markedRead(DateTime at) => AccountNotification(
        id: id,
        kind: kind,
        createdAt: createdAt,
        orderId: orderId,
        businessTitle: businessTitle,
        totalMinor: totalMinor,
        currencyCode: currencyCode,
        readAt: readAt ?? at,
      );
}

class AccountNotificationPage {
  const AccountNotificationPage({
    required this.notifications,
    required this.unreadCount,
  });

  final List<AccountNotification> notifications;
  final int unreadCount;
}

class AccountNotificationFailure implements Exception {
  const AccountNotificationFailure(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'AccountNotificationFailure($statusCode, $message)';
}

abstract class AccountNotificationRepository {
  Future<AccountNotificationPage> list({required String accessToken});

  Future<void> markRead({
    required String accessToken,
    required String notificationId,
  });

  Future<void> markAllRead({required String accessToken});
}
