import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/features/platform_admin/staff_api.dart';
import 'package:qoshni/features/platform_admin/staff_page.dart';

import '../support/fake_json_api.dart';

const _when = '2026-12-20T09:30:00Z';
const _order = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';

Map<String, Object> _roles(List<String> roles) => {
      'GET me/platform-roles': {'roles': roles},
      'GET me/second-factor': _factor(verified: true),
    };

Map<String, dynamic> _factor({bool connected = true, bool verified = false}) =>
    {'required': true, 'connected': connected, 'verified': verified};

Map<String, dynamic> _application(String status) => {
      'application_id': 'app-1',
      'trade_display_name': 'Bakery',
      'legal_business_name': 'Bakery LLC',
      'registration_identifier': 'R-1',
      'tax_identifier': 'T-1',
      'business_contact_email': null,
      'verification_status': status,
    };

Map<String, dynamic> _report({bool review = true}) => {
      'report_id': 'rep-1',
      'reason_code': 'abuse',
      'text': 'Rude',
      'created_at': _when,
      'business_title': 'Bakery',
      'review': review
          ? {
              'review_id': 'rev-1',
              'rating': 1,
              'text': 'Bad words',
              'created_at': _when,
              'reply_text': null,
              'status': 'published',
            }
          : null,
    };

Future<FakeJsonApi> _open(WidgetTester tester, Map<String, Object> answers) async {
  final api = FakeJsonApi(answers);
  await pumpPage(tester, StaffPage(api: StaffApi(api)));
  return api;
}

Future<void> _tap(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('without a role there is nothing to open', (tester) async {
    await _open(tester, _roles([]));
    expect(find.text('Your account has no staff role.'), findsOneWidget);
    expect(find.byType(Tab), findsNothing);
  });

  testWidgets('signed out and failed loads say so', (tester) async {
    await _open(tester, {'GET me/platform-roles': 401});
    expect(find.text('Sign in first.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await _open(tester, {'GET me/platform-roles': 503});
    expect(find.text('Could not load.'), findsOneWidget);
  });

  testWidgets('connects an authenticator app before anything opens', (tester) async {
    final answers = <String, Object>{
      ..._roles(['support']),
      'GET me/second-factor': _factor(connected: false),
      'POST me/second-factor/setup': {'key': 'ABCDEFGH', 'otpauth_uri': 'x'},
      'POST me/second-factor/verify': 400,
      'GET internal/support/tickets': {'tickets': <Object>[]},
    };
    final api = await _open(tester, answers);
    expect(find.byType(Tab), findsNothing);
    expect(find.byType(TextField), findsNothing);
    await _tap(tester, 'Connect the app');
    expect(find.text('ABCD EFGH'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '12345');
    await tester.pump();
    await _tap(tester, 'Confirm');
    expect(api.writes, hasLength(1));
    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    await _tap(tester, 'Confirm');
    expect(find.textContaining('wrong or out of date'), findsOneWidget);

    answers['POST me/second-factor/verify'] = <String, dynamic>{};
    answers['GET me/second-factor'] = _factor(verified: true);
    await tester.enterText(find.byType(TextField), '654321');
    await tester.pump();
    await _tap(tester, 'Confirm');
    expect(api.writes.last.$1, 'me/second-factor/verify');
    expect(api.writes.last.$2, {'code': '654321'});
    expect(find.byType(Tab), findsNWidgets(2));
  });

  testWidgets('a connected app only asks for the code', (tester) async {
    await _open(tester, {
      ..._roles(['moderator']),
      'GET me/second-factor': _factor(),
      'POST me/second-factor/verify': 429,
    });
    expect(find.text('Connect the app'), findsNothing);
    await tester.enterText(find.byType(TextField), '123456');
    await tester.pump();
    await _tap(tester, 'Confirm');
    expect(find.textContaining('15 minutes'), findsOneWidget);
  });

  testWidgets('a reviewer decides after confirming', (tester) async {
    const base = 'internal/business/onboarding/applications';
    final api = await _open(tester, {
      ..._roles(['business_onboarding_reviewer']),
      'GET $base': {
        'applications': [_application('under_review')],
      },
      'POST $base/app-1/verify': <String, dynamic>{},
      'POST $base/app-1/reject': <String, dynamic>{},
    });
    expect(find.byType(Tab), findsOneWidget);
    expect(find.text('Tax number: T-1'), findsOneWidget);
    expect(find.text('Suspend'), findsNothing);

    await _tap(tester, 'Verify');
    await _tap(tester, 'Close');
    expect(api.writes, isEmpty);
    await _tap(tester, 'Verify');
    await _tap(tester, 'Yes');
    await _tap(tester, 'Reject');
    await _tap(tester, 'Breaks the rules');
    expect(api.writes.map((w) => w.$1), ['$base/app-1/verify', '$base/app-1/reject']);
    expect(api.writes.first.$2, isEmpty);
    expect(api.writes.last.$2, {'rejection_reason_code': 'policy_violation'});
  });

  testWidgets('a moderator hides a review with a reason', (tester) async {
    final api = await _open(tester, {
      ..._roles(['moderator']),
      'GET internal/reports': {
        'reports': [_report()],
      },
      'POST internal/reviews/rev-1/hide': <String, dynamic>{},
    });
    expect(find.byType(Tab), findsNWidgets(2));
    expect(find.textContaining('Bad words'), findsOneWidget);
    await _tap(tester, 'Hide the review');
    await _tap(tester, 'Send');
    expect(api.writes.single.$1, 'internal/reviews/rev-1/hide');
    expect(api.writes.single.$2, {'reason_code': 'abuse', 'note': null});
  });

  testWidgets('a report about a shop is decided; a refusal is said', (tester) async {
    final api = await _open(tester, {
      ..._roles(['moderator']),
      'GET internal/reports': {
        'reports': [_report(review: false)],
      },
      'POST internal/reports/rep-1/decision': 409,
    });
    expect(find.text('Hide the review'), findsNothing);
    await _tap(tester, 'Dismiss the report');
    await _tap(tester, 'Send');
    expect(api.writes.single.$2, {'status': 'dismissed', 'reason_code': 'abuse', 'note': null});
    expect(find.textContaining('It did not work'), findsOneWidget);
  });

  testWidgets('support answers a question', (tester) async {
    final api = await _open(tester, {
      ..._roles(['support']),
      'GET internal/support/tickets': {
        'tickets': [
          {
            'ticket_id': 't-1',
            'category': 'order',
            'text': 'Where is it?',
            'order_id': _order,
            'answer_text': null,
            'created_at': _when,
            'user_id': 'u-1',
          },
        ],
      },
      'POST internal/support/tickets/t-1/answer': <String, dynamic>{},
    });
    expect(find.text('Order: $_order'), findsOneWidget);
    await _tap(tester, 'Answer');
    await tester.enterText(find.byType(TextField), 'On its way');
    await tester.pumpAndSettle();
    await _tap(tester, 'Send');
    expect(api.writes.single.$2, {'text': 'On its way'});
  });

  testWidgets('support finds people, orders and businesses', (tester) async {
    final api = await _open(tester, {
      ..._roles(['support']),
      'GET internal/support/tickets': {'tickets': <Object>[]},
      'POST internal/users/search': {
        'user_id': 'u-1',
        'phone': '+998901234567',
        'display_name': 'Ali',
        'status': 'active',
        'order_count': 1,
        'businesses': <Object>[],
      },
      'GET internal/businesses': {
        'businesses': [
          {'application_id': 'app-1', 'title': 'Bakery', 'verification_status': 'verified'},
        ],
      },
      'GET internal/orders': {
        'orders': [
          {
            'order_id': _order,
            'business_title': 'Milk shop',
            'status': 'accepted',
            'fulfillment_status': 'ready',
            'payment_method': 'cash',
            'payment_status': 'unpaid',
            'total_minor': 16000,
            'created_at': _when,
            'lines': [
              {'title': 'Milk', 'quantity': 2},
            ],
          },
        ],
      },
    });
    await _tap(tester, 'Search');
    api.queries.clear();
    Future<void> search(String text) async {
      await tester.enterText(find.byType(TextField), text);
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
    }

    await search('+998 90 123-45-67');
    expect(api.writes.single.$2, {'phone': '+998901234567', 'reason_code': 'support_request'});
    expect(find.text('Ali'), findsOneWidget);
    expect(find.text('Milk × 2'), findsOneWidget);

    await search(_order);
    expect(find.text('Ali'), findsNothing);
    expect(api.queries.last, {'order_id': _order, 'limit': 50});

    await search('bak');
    expect(find.text('Milk × 2'), findsNothing);
    await _tap(tester, 'Show orders');
    expect(api.queries.last, {'application_id': 'app-1', 'limit': 50});

    api.answers['POST internal/users/search'] = 404;
    await search('+998900000000');
    expect(find.text('Nothing found.'), findsOneWidget);
    expect(find.text('Bakery'), findsNothing);
  });
}
