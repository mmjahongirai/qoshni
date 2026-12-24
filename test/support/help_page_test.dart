import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/features/support/ask_support.dart';
import 'package:qoshni/features/support/help_page.dart';
import 'package:qoshni/features/support/support_ticket.dart';

import 'fake_json_api.dart';

Map<String, dynamic> _ticket(String text, {String? answer}) => {
      'ticket_id': text,
      'category': 'payment',
      'text': text,
      'order_id': null,
      'answer_text': answer,
      'created_at': '2026-12-20T09:30:00Z',
    };

void main() {
  testWidgets('shows the questions with and without an answer', (tester) async {
    final api = FakeJsonApi({
      'GET support/tickets': {
        'tickets': [_ticket('Paid twice?', answer: 'No, once.'), _ticket('Where?')],
      },
    });
    await pumpPage(tester, HelpPage(repository: SupportRepository(api)));
    expect(find.text('Answer: No, once.'), findsOneWidget);
    expect(find.text('Waiting for an answer'), findsOneWidget);
    await tester.tap(find.text('How do I pay?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('In cash'), findsOneWidget);
  });

  testWidgets('a question needs a topic and words', (tester) async {
    final api = FakeJsonApi({
      'GET support/tickets': {'tickets': <Object>[]},
      'POST support/tickets': _ticket('x'),
    });
    await pumpPage(tester, HelpPage(repository: SupportRepository(api)));
    await tester.tap(find.text('Write to support'));
    await tester.pumpAndSettle();
    FilledButton send() => tester.widget(find.widgetWithText(FilledButton, 'Send'));
    await tester.enterText(find.byType(TextField), '  Help me ');
    await tester.pumpAndSettle();
    expect(send().onPressed, isNull);
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Account').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    final (path, body) = api.writes.single;
    expect(path, 'support/tickets');
    expect(body, {'category': 'account', 'text': 'Help me', 'order_id': null});
    expect(find.textContaining('Sent.'), findsOneWidget);
    expect(api.queries, hasLength(2));
  });

  testWidgets('a problem with an order carries its number', (tester) async {
    final api = FakeJsonApi({'POST support/tickets': 429});
    await pumpPage(
      tester,
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => askSupport(
              context,
              repository: SupportRepository(api),
              orderId: 'order-1',
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Broken');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(api.writes.single.$2, {'category': 'order', 'text': 'Broken', 'order_id': 'order-1'});
    expect(find.textContaining('Too many questions today'), findsOneWidget);
  });

  testWidgets('signed out people read, but sign in to write', (tester) async {
    await pumpPage(tester, HelpPage(repository: SupportRepository(FakeJsonApi({}, token: null))));
    expect(find.text('How do I pay?'), findsOneWidget);
    await tester.tap(find.text('Write to support'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in to write to support.'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('a failed load is said, not hidden', (tester) async {
    await pumpPage(
      tester,
      HelpPage(repository: SupportRepository(FakeJsonApi({'GET support/tickets': 503}))),
    );
    expect(find.text('Could not load your questions.'), findsOneWidget);
  });
}
