import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_branches_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_catalog_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_catalog_status_card.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_staff_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_order_inbox_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_trade_rules_section.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/staff_invitations_section.dart';
import 'package:qoshni/routing/route_paths.dart';

class BusinessCenterPage extends StatelessWidget {
  const BusinessCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(l10n.businessCenterTitle),
      ),
      body: SafeArea(
        child: ResponsiveLayout(
          phone: _BusinessCenterBody(maxWidth: 520, l10n: l10n),
          tablet: _BusinessCenterBody(maxWidth: 760, l10n: l10n),
        ),
      ),
    );
  }
}

class _BusinessCenterBody extends StatelessWidget {
  const _BusinessCenterBody({
    required this.maxWidth,
    required this.l10n,
  });

  final double maxWidth;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        padding: responsivePagePadding(context),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const StaffInvitationsSection(),
              AppSurfaceCard(
                onTap: () => context.push(RoutePaths.businessOnboardingHub),
                child: Row(
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.businessCenterOnboardingTitle,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.businessCenterOnboardingBody,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              const BusinessLiveCatalogStatusCard(),
              const SizedBox(height: AppSpacing.md),
              const BusinessOrderInboxSection(),
              const SizedBox(height: AppSpacing.md),
              const BusinessLiveCatalogSection(),
              const SizedBox(height: AppSpacing.md),
              const BusinessTradeRulesSection(),
              const BusinessLiveBranchesSection(),
              const SizedBox(height: AppSpacing.md),
              const BusinessLiveStaffSection(),
              const SizedBox(height: AppSpacing.md),
              AppSurfaceCard(
                onTap: () => context.push(RoutePaths.businessReviews),
                child: Row(
                  children: [
                    Icon(
                      Icons.rate_review_outlined,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.businessCenterReviewsTitle,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.businessCenterReviewsBody,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
