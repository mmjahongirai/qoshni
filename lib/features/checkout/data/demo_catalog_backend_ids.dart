import 'package:qoshni/features/home/presentation/data/mock_business_id.dart';

/// Backend stable IDs of the pre-launch demo businesses.
///
/// The backend seed (`python -m app.jobs.seed_demo_catalog`) creates one
/// verified "Namuna" business per [MockBusinessId] with deterministic UUIDv5
/// IDs, and offerings whose stable IDs equal the [MockCatalogItemId] route
/// params. Checkout sends these IDs so the server prices lines from its own
/// catalog. Remove this bridge once the storefront lists businesses from the
/// API instead of the built-in samples.
const Map<MockBusinessId, String> kDemoBusinessBackendStableIds = {
  MockBusinessId.barakaMarket:
      'business:onboarding:6204d5f2-e0eb-51dc-9252-b75d6ac05f67',
  MockBusinessId.samarkandCafe:
      'business:onboarding:9356fb5e-cde3-5322-a763-c44093388531',
  MockBusinessId.shifoPlus:
      'business:onboarding:4209b1fe-659e-5411-93d1-d280da5791e8',
  MockBusinessId.sampleTechCorner:
      'business:onboarding:71e00a8b-cc32-5ff6-b7ac-75d894979ab3',
  MockBusinessId.sampleStyleShop:
      'business:onboarding:d08e2f91-dbb4-5d47-8a63-a379cec7f1a0',
  MockBusinessId.samplePipeFix:
      'business:onboarding:0f6aeb5b-1296-57d0-8187-7cf6008c5ac7',
  MockBusinessId.sampleElectricHelp:
      'business:onboarding:083ca9af-180b-547b-adf5-9fc308297c99',
  MockBusinessId.sampleApartmentHub:
      'business:onboarding:1eae512b-1ad5-5427-9351-2df2502d47ef',
  MockBusinessId.sampleCarRent:
      'business:onboarding:e6575a17-e8eb-5384-b220-42f937dfa6ef',
};

/// Maps a cart business ID to the ID the backend knows.
///
/// Sample route params (e.g. `baraka-market`) become their seeded backend ID;
/// anything else (already a backend ID) is sent unchanged.
String backendBusinessStableId(String businessStableId) {
  final mock = tryParseMockBusinessId(businessStableId);
  if (mock == null) {
    return businessStableId;
  }
  return kDemoBusinessBackendStableIds[mock] ?? businessStableId;
}
