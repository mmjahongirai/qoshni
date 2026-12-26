/// Central route path constants.
abstract final class RoutePaths {
  static const String home = '/';
  static const String map = '/map';
  static const String search = '/search';
  static const String categoryListing = '/category/:categoryId';
  static const String businessDetail = '/business/:businessId';
  static const String catalogItemDetail =
      '/business/:businessId/catalog/:catalogItemId';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String authSignIn = '/profile/sign-in';
  static const String authSessions = '/profile/sessions';
  static const String wallet = '/profile/wallet';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String myOrders = '/my-orders';
  static const String help = '/help';
  static const String legal = '/legal/:document';
  static const String staff = '/admin';
  static const String notificationsInbox = '/notifications';

  static const String businessCenter = '/business-center';
  static const String businessOnboardingHub = '/business-center/onboarding';
  static const String businessOnboardingApplication =
      '/business-center/onboarding/:applicationId';
  static const String businessBranches = '/business-center/branches';
  static const String businessStaff = '/business-center/staff';

  static const String businessReviews = '/business-center/reviews';

  static const String platformAdminGovernanceRoles =
      '/admin/governance/roles';
  static const String platformAdminBusinessVerification =
      '/admin/governance/business-verification';
  static const String platformAdminModeration =
      '/admin/governance/moderation';
  static const String platformAdminSupportCases =
      '/admin/governance/support-cases';
  static const String platformAdminGovernanceAudit =
      '/admin/governance/audit';
  static const String platformAdminGovernanceConfiguration =
      '/admin/governance/configuration';
  static const String platformAdminGovernanceApprovals =
      '/admin/governance/approvals';
  static const String platformAdminGovernanceOperations =
      '/admin/governance/operations';
}

abstract final class RouteNames {
  static const String home = 'home';
  static const String map = 'map';
  static const String search = 'search';
  static const String categoryListing = 'categoryListing';
  static const String businessDetail = 'businessDetail';
  static const String catalogItemDetail = 'catalogItemDetail';
  static const String favorites = 'favorites';
  static const String profile = 'profile';
  static const String authSignIn = 'authSignIn';
  static const String authSessions = 'authSessions';
  static const String wallet = 'wallet';
  static const String cart = 'cart';
  static const String checkout = 'checkout';
  static const String myOrders = 'myOrders';
  static const String help = 'help';
  static const String legal = 'legal';
  static const String staff = 'staff';
  static const String notificationsInbox = 'notificationsInbox';
  static const String businessCenter = 'businessCenter';
  static const String businessOnboardingHub = 'businessOnboardingHub';
  static const String businessOnboardingApplication =
      'businessOnboardingApplication';
  static const String businessBranches = 'businessBranches';
  static const String businessStaff = 'businessStaff';
  static const String businessReviews = 'businessReviews';
  static const String platformAdminGovernanceRoles =
      'platformAdminGovernanceRoles';
  static const String platformAdminBusinessVerification =
      'platformAdminBusinessVerification';
  static const String platformAdminModeration = 'platformAdminModeration';
  static const String platformAdminSupportCases = 'platformAdminSupportCases';
  static const String platformAdminGovernanceAudit =
      'platformAdminGovernanceAudit';
  static const String platformAdminGovernanceConfiguration =
      'platformAdminGovernanceConfiguration';
  static const String platformAdminGovernanceApprovals =
      'platformAdminGovernanceApprovals';
  static const String platformAdminGovernanceOperations =
      'platformAdminGovernanceOperations';
}
