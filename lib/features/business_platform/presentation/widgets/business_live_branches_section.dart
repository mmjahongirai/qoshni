import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_live_branch_editor_page.dart';

String liveBranchStatusLabel(AppLocalizations l10n, LiveBranchStatus status) {
  return switch (status) {
    LiveBranchStatus.active => l10n.businessLiveBranchStatusActive,
    LiveBranchStatus.temporarilyClosed =>
      l10n.businessLiveBranchStatusTemporarilyClosed,
    LiveBranchStatus.inactive => l10n.businessLiveBranchStatusInactive,
  };
}

String liveBranchOpenLabel(AppLocalizations l10n, LiveBranch branch) {
  return switch (branch.isOpenNow) {
    true => l10n.businessLiveBranchOpenNow,
    false => l10n.businessLiveBranchClosedNow,
    null => l10n.businessLiveBranchNoHours,
  };
}

/// Server branches of the linked business, with add and edit.
///
/// Hidden until a verified business is linked.
class BusinessLiveBranchesSection extends StatefulWidget {
  const BusinessLiveBranchesSection({super.key, this.controller});

  final BusinessLiveBranchesController? controller;

  @override
  State<BusinessLiveBranchesSection> createState() =>
      _BusinessLiveBranchesSectionState();
}

class _BusinessLiveBranchesSectionState
    extends State<BusinessLiveBranchesSection> {
  late final BusinessLiveBranchesController _branches;
  String? _watchedApplicationId;

  @override
  void initState() {
    super.initState();
    _branches = widget.controller ?? getIt<BusinessLiveBranchesController>();
    _branches.integration.addListener(_onLinkChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onLinkChanged());
  }

  @override
  void dispose() {
    _branches.integration.removeListener(_onLinkChanged);
    super.dispose();
  }

  void _onLinkChanged() {
    final id = _branches.isReady ? _branches.integration.applicationId : null;
    if (id == _watchedApplicationId) {
      return;
    }
    _watchedApplicationId = id;
    _branches.load();
  }

  void _openEditor(LiveBranch? branch) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BusinessLiveBranchEditorPage(
          controller: _branches,
          branch: branch,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: _branches,
      builder: (context, _) {
        if (!_branches.isReady) {
          return const SizedBox.shrink();
        }
        final business = _branches.business;
        return AppSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.store_mall_directory_outlined,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      l10n.businessLiveBranchesTitle,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('business-live-branches-refresh'),
                    tooltip: l10n.businessLiveBranchesRefresh,
                    onPressed: _branches.loading ? null : _branches.load,
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
              Text(
                business != null && !business.isActive
                    ? l10n.businessLiveBranchesSuspended
                    : l10n.businessLiveBranchesHint,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (_branches.failure != null && business == null)
                Text(
                  l10n.businessLiveBranchesLoadFailed,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.error,
                  ),
                )
              else if (_branches.loading && business == null)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: CircularProgressIndicator(),
                  ),
                )
              else ...[
                if (_branches.branches.isEmpty)
                  Text(
                    l10n.businessLiveBranchesEmpty,
                    style: textTheme.bodyMedium,
                  ),
                for (final branch in _branches.branches)
                  ListTile(
                    key: ValueKey('business-live-branch-${branch.branchId}'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(branch.name),
                    subtitle: Text(
                      '${branch.city}, ${branch.addressText}\n'
                      '${liveBranchStatusLabel(l10n, branch.status)} · '
                      '${liveBranchOpenLabel(l10n, branch)}',
                    ),
                    isThreeLine: true,
                    trailing: _branches.canEdit
                        ? const Icon(Icons.chevron_right)
                        : null,
                    onTap: _branches.canEdit ? () => _openEditor(branch) : null,
                  ),
                if (_branches.canEdit)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      key: const ValueKey('business-live-branch-add'),
                      onPressed: () => _openEditor(null),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.businessLiveBranchesAdd),
                    ),
                  ),
              ],
            ],
          ),
        );
      },
    );
  }
}
