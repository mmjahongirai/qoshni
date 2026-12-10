import 'package:flutter/foundation.dart';
import 'package:qoshni/features/notifications/account/account_notification.dart';

/// The signed-in user's server notifications (order updates).
///
/// Shows only what the server returned. Without a session it is empty.
class AccountNotificationController extends ChangeNotifier {
  AccountNotificationController({
    required this.repository,
    required this.accessToken,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final AccountNotificationRepository repository;

  /// Current access token, or null when signed out.
  final String? Function() accessToken;
  final DateTime Function() _clock;

  bool loading = false;
  bool failed = false;
  List<AccountNotification> notifications = const [];
  int unreadCount = 0;

  bool get isSignedIn => (accessToken() ?? '').isNotEmpty;

  Future<void> load() async {
    final token = accessToken();
    if (token == null || token.isEmpty) {
      notifications = const [];
      unreadCount = 0;
      failed = false;
      notifyListeners();
      return;
    }
    loading = true;
    failed = false;
    notifyListeners();
    try {
      final page = await repository.list(accessToken: token);
      notifications = page.notifications;
      unreadCount = page.unreadCount;
    } on AccountNotificationFailure {
      failed = true;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> markRead(String id) async {
    final token = accessToken();
    final index = notifications.indexWhere((n) => n.id == id);
    if (token == null || index < 0 || !notifications[index].isUnread) {
      return;
    }
    try {
      await repository.markRead(accessToken: token, notificationId: id);
    } on AccountNotificationFailure {
      failed = true;
      notifyListeners();
      return;
    }
    final now = _clock();
    notifications = [
      for (final n in notifications) n.id == id ? n.markedRead(now) : n,
    ];
    unreadCount = notifications.where((n) => n.isUnread).length;
    failed = false;
    notifyListeners();
  }

  Future<void> markAllRead() async {
    final token = accessToken();
    if (token == null || unreadCount == 0) {
      return;
    }
    try {
      await repository.markAllRead(accessToken: token);
    } on AccountNotificationFailure {
      failed = true;
      notifyListeners();
      return;
    }
    final now = _clock();
    notifications = [for (final n in notifications) n.markedRead(now)];
    unreadCount = 0;
    failed = false;
    notifyListeners();
  }
}
