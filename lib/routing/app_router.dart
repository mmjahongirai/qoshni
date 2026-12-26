import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/logging/app_logger.dart';
import 'package:qoshni/features/home/presentation/pages/home_page.dart';
import 'package:qoshni/features/home/presentation/map/qoshni_map_route_intent.dart';
import 'package:qoshni/features/home/presentation/pages/map_placeholder_page.dart';
import 'package:qoshni/features/home/presentation/data/service_category_id.dart';
import 'package:qoshni/features/home/presentation/pages/business_detail_page.dart';
import 'package:qoshni/features/home/presentation/pages/cart_page.dart';
import 'package:qoshni/features/home/presentation/pages/checkout_page.dart';
import 'package:qoshni/features/legal/legal_page.dart';
import 'package:qoshni/features/notifications/account/notification_inbox_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_admin_roles_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_business_verification_queue_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_moderation_queue_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_support_cases_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_governance_audit_trail_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_governance_configuration_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_governance_approvals_page.dart';
import 'package:qoshni/features/platform_governance/presentation/pages/platform_governance_operations_page.dart';
import 'package:qoshni/features/home/presentation/pages/catalog_item_detail_page.dart';
import 'package:qoshni/features/home/presentation/pages/favorites_page.dart';
import 'package:qoshni/features/home/presentation/pages/profile_page.dart';
import 'package:qoshni/features/home/presentation/pages/category_listing_page.dart';
import 'package:qoshni/features/home/presentation/pages/search_page.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_center_page.dart';
import 'package:qoshni/features/auth/presentation/pages/auth_sessions_page.dart';
import 'package:qoshni/features/auth/presentation/pages/auth_sign_in_page.dart';
import 'package:qoshni/features/business_onboarding/presentation/pages/onboarding_application_page.dart';
import 'package:qoshni/features/business_onboarding/presentation/pages/onboarding_hub_page.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_reviews_page.dart';
import 'package:qoshni/features/wallet/presentation/pages/wallet_page.dart';
import 'package:qoshni/features/orders/presentation/my_orders_page.dart';
import 'package:qoshni/features/platform_admin/staff_page.dart';
import 'package:qoshni/features/support/help_page.dart';
import 'package:qoshni/routing/route_paths.dart';

/// Application router. Add feature routes here as modules are introduced.
class AppRouter {
  AppRouter({required AppLogger this._logger});

  final AppLogger _logger;

  late final GoRouter router = GoRouter(
    initialLocation: RoutePaths.home,
    debugLogDiagnostics: true,
    observers: [_LoggingNavigatorObserver(_logger)],
    routes: [
      GoRoute(
        path: RoutePaths.home,
        name: RouteNames.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: RoutePaths.map,
        name: RouteNames.map,
        builder: (context, state) {
          final intent = state.extra is QoshniMapRouteIntent
              ? state.extra! as QoshniMapRouteIntent
              : const QoshniMapRouteIntent();
          return MapPlaceholderPage(intent: intent);
        },
      ),
      GoRoute(
        path: RoutePaths.search,
        name: RouteNames.search,
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: RoutePaths.categoryListing,
        name: RouteNames.categoryListing,
        builder: (context, state) {
          final categoryId = tryParseServiceCategoryId(
            state.pathParameters['categoryId'],
          );
          return CategoryListingPage(categoryId: categoryId);
        },
      ),
      GoRoute(
        path: RoutePaths.businessDetail,
        name: RouteNames.businessDetail,
        builder: (context, state) {
          final businessId = state.pathParameters['businessId']!;
          // A link to another shop needs a new page, not the old one's state.
          return BusinessDetailPage(
            key: ValueKey(businessId),
            businessId: businessId,
          );
        },
        routes: [
          GoRoute(
            path: 'catalog/:catalogItemId',
            name: RouteNames.catalogItemDetail,
            builder: (context, state) {
              final businessId = state.pathParameters['businessId']!;
              final catalogItemId = state.pathParameters['catalogItemId']!;
              return CatalogItemDetailPage(
                key: ValueKey('$businessId/$catalogItemId'),
                businessId: businessId,
                catalogItemId: catalogItemId,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: RoutePaths.favorites,
        name: RouteNames.favorites,
        builder: (context, state) => const FavoritesPage(),
      ),
      GoRoute(
        path: RoutePaths.profile,
        name: RouteNames.profile,
        builder: (context, state) => const ProfilePage(),
        routes: [
          GoRoute(
            path: 'sign-in',
            name: RouteNames.authSignIn,
            builder: (context, state) => const AuthSignInPage(),
          ),
          GoRoute(
            path: 'sessions',
            name: RouteNames.authSessions,
            builder: (context, state) => const AuthSessionsPage(),
          ),
          GoRoute(
            path: 'wallet',
            name: RouteNames.wallet,
            builder: (context, state) => const WalletPage(),
          ),
        ],
      ),
      GoRoute(
        path: RoutePaths.cart,
        name: RouteNames.cart,
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: RoutePaths.checkout,
        name: RouteNames.checkout,
        builder: (context, state) => const CheckoutPage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminGovernanceRoles,
        name: RouteNames.platformAdminGovernanceRoles,
        builder: (context, state) => const PlatformAdminRolesPage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminBusinessVerification,
        name: RouteNames.platformAdminBusinessVerification,
        builder: (context, state) =>
            const PlatformBusinessVerificationQueuePage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminModeration,
        name: RouteNames.platformAdminModeration,
        builder: (context, state) => const PlatformModerationQueuePage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminSupportCases,
        name: RouteNames.platformAdminSupportCases,
        builder: (context, state) => const PlatformSupportCasesPage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminGovernanceAudit,
        name: RouteNames.platformAdminGovernanceAudit,
        builder: (context, state) => const PlatformGovernanceAuditTrailPage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminGovernanceConfiguration,
        name: RouteNames.platformAdminGovernanceConfiguration,
        builder: (context, state) =>
            const PlatformGovernanceConfigurationPage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminGovernanceApprovals,
        name: RouteNames.platformAdminGovernanceApprovals,
        builder: (context, state) => const PlatformGovernanceApprovalsPage(),
      ),
      GoRoute(
        path: RoutePaths.platformAdminGovernanceOperations,
        name: RouteNames.platformAdminGovernanceOperations,
        builder: (context, state) => const PlatformGovernanceOperationsPage(),
      ),
      GoRoute(
        path: RoutePaths.notificationsInbox,
        name: RouteNames.notificationsInbox,
        builder: (context, state) => const NotificationInboxPage(),
      ),
      GoRoute(
        path: RoutePaths.myOrders,
        name: RouteNames.myOrders,
        builder: (context, state) => const MyOrdersPage(),
      ),
      GoRoute(
        path: RoutePaths.help,
        name: RouteNames.help,
        builder: (context, state) => const HelpPage(),
      ),
      GoRoute(
        path: RoutePaths.legal,
        name: RouteNames.legal,
        builder: (context, state) => LegalPage(
          document: LegalDocument.values
                  .asNameMap()[state.pathParameters['document']] ??
              LegalDocument.terms,
        ),
      ),
      GoRoute(
        path: RoutePaths.staff,
        name: RouteNames.staff,
        builder: (context, state) => const StaffPage(),
      ),
      GoRoute(
        path: RoutePaths.businessCenter,
        name: RouteNames.businessCenter,
        builder: (context, state) => const BusinessCenterPage(),
        routes: [
          GoRoute(
            path: 'onboarding',
            name: RouteNames.businessOnboardingHub,
            builder: (context, state) => const OnboardingHubPage(),
            routes: [
              GoRoute(
                path: ':applicationId',
                name: RouteNames.businessOnboardingApplication,
                builder: (context, state) {
                  return OnboardingApplicationPage(
                    applicationId: state.pathParameters['applicationId']!,
                  );
                },
              ),
            ],
          ),
          // The branches and staff live on the business center itself.
          GoRoute(
            path: 'branches',
            name: RouteNames.businessBranches,
            redirect: (context, state) => RoutePaths.businessCenter,
          ),
          GoRoute(
            path: 'reviews',
            name: RouteNames.businessReviews,
            builder: (context, state) => const BusinessReviewsPage(),
          ),
          GoRoute(
            path: 'staff',
            name: RouteNames.businessStaff,
            redirect: (context, state) => RoutePaths.businessCenter,
          ),
        ],
      ),
    ],
  );
}

class _LoggingNavigatorObserver extends NavigatorObserver {
  _LoggingNavigatorObserver(this._logger);

  final AppLogger _logger;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _logger.debug('Nav push: ${route.settings.name ?? route.settings}');
  }
}
