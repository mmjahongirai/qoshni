import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/reviews/presentation/shop_reviews_section.dart';

import 'fake_reviews.dart';

Future<void> _pump(WidgetTester tester, FakeReviews reviews, {String? token = 'tok'}) async {
  tester.view.physicalSize = const Size(420, 6000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(
        body: SingleChildScrollView(
          child: ShopReviewsSection(
            businessStableId: 'shop-1',
            repository: reviews,
            accessToken: () => token,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _report(WidgetTester tester, Finder button) async {
  await tester.tap(button);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Reason'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Fraud').last);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Send'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the average, the reviews and the answers', (tester) async {
    await _pump(
      tester,
      FakeReviews([review('r1', text: 'Fresh bread', reply: 'Thank you'), review('r2')]),
    );
    expect(find.text('4.3 · reviews: 2'), findsOneWidget);
    expect(find.text('Fresh bread'), findsOneWidget);
    expect(find.text('Store’s answer: Thank you'), findsOneWidget);
    expect(find.text('Answer'), findsNothing);
  });

  testWidgets('without reviews no rating is made up', (tester) async {
    await _pump(tester, FakeReviews([]));
    expect(find.text('No reviews yet.'), findsOneWidget);
    expect(find.byIcon(Icons.star_rounded), findsNothing);
  });

  testWidgets('a failed load says so and can be repeated', (tester) async {
    final reviews = FakeReviews([review('r1', text: 'Fresh bread')])..failWith = 503;
    await _pump(tester, reviews);
    expect(find.text('Could not load the reviews.'), findsOneWidget);
    expect(find.text('No reviews yet.'), findsNothing);
    reviews.failWith = null;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Fresh bread'), findsOneWidget);
  });

  testWidgets('more reviews come page by page, none twice', (tester) async {
    final reviews = FakeReviews([for (var i = 0; i < 25; i++) review('r$i', text: 'text $i.')]);
    await _pump(tester, reviews);
    expect(find.text('text 20.'), findsNothing);
    // Someone writes a review between the pages.
    reviews.all = [review('new', text: 'just now'), ...reviews.all];
    await tester.tap(find.text('Show more'));
    await tester.pumpAndSettle();
    expect(reviews.calls, ['shop:shop-1:0', 'shop:shop-1:20']);
    expect(find.text('text 19.'), findsOneWidget);
    expect(find.text('text 24.'), findsOneWidget);
    expect(find.text('Show more'), findsNothing);
  });

  testWidgets('a review and the store can be reported', (tester) async {
    final reviews = FakeReviews([review('r1')]);
    await _pump(tester, reviews);
    await _report(tester, find.byTooltip('Report this review'));
    expect(find.textContaining('Report sent'), findsOneWidget);
    ScaffoldMessenger.of(tester.element(find.text('Buyer reviews'))).clearSnackBars();
    await tester.pumpAndSettle();

    await _report(tester, find.text('Report this store'));
    expect(reviews.calls.skip(1), [
      'report:review:r1:fraud:null',
      'report:business:shop-1:fraud:null',
    ]);
    ScaffoldMessenger.of(tester.element(find.text('Buyer reviews'))).clearSnackBars();
    await tester.pumpAndSettle();

    reviews.failWith = 429;
    await _report(tester, find.text('Report this store'));
    expect(find.textContaining('Too many reports today'), findsOneWidget);
  });

  testWidgets('signed out people are asked to sign in first', (tester) async {
    final reviews = FakeReviews([]);
    await _pump(tester, reviews, token: null);
    await tester.tap(find.text('Report this store'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in to send a report.'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });
}
