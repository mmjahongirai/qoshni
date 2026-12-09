import 'package:flutter_test/flutter_test.dart';
import 'package:qoshni/features/checkout/data/demo_catalog_backend_ids.dart';
import 'package:qoshni/features/home/presentation/data/mock_business_id.dart';

void main() {
  final backendIdPattern = RegExp(
    r'^business:onboarding:[0-9a-f]{8}-[0-9a-f]{4}-5[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
  );

  test('every sample business has a distinct seeded backend ID', () {
    expect(
      kDemoBusinessBackendStableIds.keys.toSet(),
      MockBusinessId.values.toSet(),
    );
    final ids = kDemoBusinessBackendStableIds.values.toList();
    expect(ids.toSet().length, ids.length);
    for (final id in ids) {
      expect(backendIdPattern.hasMatch(id), isTrue, reason: id);
    }
  });

  test('sample route params map to backend IDs', () {
    expect(
      backendBusinessStableId('baraka-market'),
      'business:onboarding:6204d5f2-e0eb-51dc-9252-b75d6ac05f67',
    );
  });

  test('backend IDs and unknown IDs pass through unchanged', () {
    const backendId =
        'business:onboarding:00000000-0000-0000-0000-000000000000';
    expect(backendBusinessStableId(backendId), backendId);
    expect(backendBusinessStableId('unknown-shop'), 'unknown-shop');
  });
}
