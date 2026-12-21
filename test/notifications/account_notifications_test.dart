import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/notifications/account/account_notification.dart';
import 'package:qoshni/features/notifications/account/account_notification_controller.dart';
import 'package:qoshni/features/notifications/account/account_notifications_section.dart';

class _FakeRepository implements AccountNotificationRepository {
  _FakeRepository(this.items);

  List<AccountNotification> items;
  bool failList = false;
  final List<String> calls = [];

  @override
  Future<AccountNotificationPage> list({required String accessToken}) async {
    calls.add('list:$accessToken');
    if (failList) {
      throw const AccountNotificationFailure('down', statusCode: 503);
    }
    return AccountNotificationPage(
      notifications: items,
      unreadCount: items.where((n) => n.isUnread).length,
    );
  }

  @override
  Future<void> markRead({
    required String accessToken,
    required String notificationId,
  }) async {
    calls.add('read:$notificationId');
  }

  @override
  Future<void> markAllRead({required String accessToken}) async {
    calls.add('read-all');
  }
}

AccountNotification _notice(
  String id,
  AccountNotificationKind kind, {
  bool read = false,
}) =>
    AccountNotification(
      id: id,
      kind: kind,
      createdAt: DateTime(2026, 12, 10, 18, 33),
      orderId: 'order-$id',
      businessTitle: 'Namuna — Baraka Market',
      totalMinor: 8000,
      currencyCode: 'UZS',
      readAt: read ? DateTime(2026, 12, 10, 18, 40) : null,
    );

Widget _host(AccountNotificationController controller) => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ListView(
          children: [AccountNotificationsSection(controller: controller)],
        ),
      ),
    );

void main() {
  test('parses server json, unknown kinds fall back', () {
    final parsed = AccountNotification.fromJson({
      'notification_id': 'n1',
      'kind': 'order_accepted',
      'order_id': 'o1',
      'business_application_id': 'a1',
      'business_title': 'Baraka',
      'total_minor': 8000,
      'currency_code': 'UZS',
      'created_at': '2026-12-10T13:33:00Z',
      'read_at': null,
    });
    expect(parsed.kind, AccountNotificationKind.orderAccepted);
    expect(parsed.isUnread, isTrue);
    expect(parsed.totalMinor, 8000);
    expect(
      AccountNotificationKind.fromWire('order_ready'),
      AccountNotificationKind.orderReady,
    );
    expect(
      AccountNotificationKind.fromWire('order_fulfilled'),
      AccountNotificationKind.orderFulfilled,
    );
    expect(
      AccountNotificationKind.fromWire('something_new'),
      AccountNotificationKind.unknown,
    );
  });

  test('signed out: no request and nothing shown', () async {
    final repo = _FakeRepository([_notice('1', AccountNotificationKind.orderPlaced)]);
    final controller =
        AccountNotificationController(repository: repo, accessToken: () => null);

    await controller.load();

    expect(repo.calls, isEmpty);
    expect(controller.notifications, isEmpty);
    expect(controller.isSignedIn, isFalse);
  });

  test('mark read and mark all read update counts after the server agrees',
      () async {
    final repo = _FakeRepository([
      _notice('1', AccountNotificationKind.orderAccepted),
      _notice('2', AccountNotificationKind.orderRejected),
      _notice('3', AccountNotificationKind.orderExpired, read: true),
    ]);
    final controller =
        AccountNotificationController(repository: repo, accessToken: () => 't');

    await controller.load();
    expect(controller.unreadCount, 2);

    await controller.markRead('1');
    await controller.markRead('3'); // already read: no request
    expect(controller.unreadCount, 1);

    await controller.markAllRead();
    expect(controller.unreadCount, 0);
    expect(controller.notifications.every((n) => !n.isUnread), isTrue);
    expect(repo.calls, ['list:t', 'read:1', 'read-all']);
  });

  test('load failure is reported, not hidden', () async {
    final repo = _FakeRepository(const [])..failList = true;
    final controller =
        AccountNotificationController(repository: repo, accessToken: () => 't');

    await controller.load();

    expect(controller.failed, isTrue);
    expect(controller.notifications, isEmpty);
  });

  testWidgets('section lists order updates and marks one read on tap',
      (tester) async {
    final repo = _FakeRepository([
      _notice('1', AccountNotificationKind.orderPlaced),
      _notice('2', AccountNotificationKind.orderAccepted, read: true),
    ]);
    final controller =
        AccountNotificationController(repository: repo, accessToken: () => 't');

    await tester.pumpWidget(_host(controller));
    await tester.pumpAndSettle();

    expect(find.text('Order updates (1)'), findsOneWidget);
    expect(find.text('New order'), findsOneWidget);
    expect(find.text('Your order was accepted'), findsOneWidget);
    expect(find.text('Namuna — Baraka Market · 8,000 so‘m'), findsNWidgets(2));

    await tester.tap(find.byKey(const ValueKey('account-notification-1')));
    await tester.pumpAndSettle();

    expect(repo.calls, contains('read:1'));
    expect(find.text('Order updates'), findsOneWidget);
    expect(find.byKey(const ValueKey('account-notifications-read-all')),
        findsNothing);
  });

  testWidgets('section is hidden when signed out', (tester) async {
    final controller = AccountNotificationController(
      repository: _FakeRepository(const []),
      accessToken: () => null,
    );

    await tester.pumpWidget(_host(controller));
    await tester.pumpAndSettle();

    expect(find.text('Order updates'), findsNothing);
  });
}
