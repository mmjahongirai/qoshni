import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/business_platform/application/business_live_staff_controller.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_live_staff_editor_page.dart';

String liveStaffRoleLabel(AppLocalizations l10n, BusinessMemberRole role) {
  return switch (role) {
    BusinessMemberRole.owner => l10n.businessLiveStaffRoleOwner,
    BusinessMemberRole.manager => l10n.businessLiveStaffRoleManager,
    BusinessMemberRole.operator => l10n.businessLiveStaffRoleOperator,
  };
}

/// Staff of the linked business: invite, change role or branches, remove.
///
/// Shown to the owner only.
class BusinessLiveStaffSection extends StatefulWidget {
  const BusinessLiveStaffSection({super.key, this.controller});

  final BusinessLiveStaffController? controller;

  @override
  State<BusinessLiveStaffSection> createState() =>
      _BusinessLiveStaffSectionState();
}

class _BusinessLiveStaffSectionState extends State<BusinessLiveStaffSection> {
  late final BusinessLiveStaffController _staff;
  String? _watchedBusinessId;

  @override
  void initState() {
    super.initState();
    _staff = widget.controller ?? getIt<BusinessLiveStaffController>();
    _staff.branches.addListener(_onBusinessChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onBusinessChanged());
  }

  @override
  void dispose() {
    _staff.branches.removeListener(_onBusinessChanged);
    super.dispose();
  }

  void _onBusinessChanged() {
    final id = _staff.isAvailable ? _staff.branches.business?.businessId : null;
    if (id == _watchedBusinessId) {
      return;
    }
    _watchedBusinessId = id;
    _staff.load();
  }

  void _openEditor(LiveStaffMember? member) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            BusinessLiveStaffEditorPage(controller: _staff, member: member),
      ),
    );
  }

  String _subtitle(AppLocalizations l10n, LiveStaffMember member) {
    final branchIds = member.branchIds;
    final where = branchIds == null
        ? l10n.businessLiveStaffAllBranches
        : [
            for (final id in branchIds)
              _staff.branches.findById(id)?.name ?? '—',
          ].join(', ');
    final state = member.isActive
        ? null
        : member.invitationExpired(DateTime.now())
            ? l10n.businessLiveStaffInviteExpired
            : l10n.businessLiveStaffInvited;
    return [
      '${liveStaffRoleLabel(l10n, member.role)} · $where',
      ?state,
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: Listenable.merge([_staff, _staff.branches]),
      builder: (context, _) {
        if (!_staff.isAvailable) {
          return const SizedBox.shrink();
        }
        return AppSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.badge_outlined, color: colorScheme.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      l10n.businessLiveStaffTitle,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('business-live-staff-refresh'),
                    tooltip: l10n.businessLiveStaffRefresh,
                    onPressed: _staff.loading ? null : _staff.load,
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
              Text(
                l10n.businessLiveStaffHint,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (_staff.loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (_staff.staff.isEmpty && _staff.failure != null)
                Text(
                  l10n.businessLiveStaffLoadFailed,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.error,
                  ),
                )
              else ...[
                if (_staff.staff.isEmpty)
                  Text(
                    l10n.businessLiveStaffEmpty,
                    style: textTheme.bodyMedium,
                  ),
                for (final member in _staff.staff)
                  ListTile(
                    key: ValueKey('business-live-staff-${member.staffId}'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      (member.displayName?.trim().isNotEmpty ?? false)
                          ? '${member.displayName!.trim()} · ${member.phone}'
                          : member.phone,
                    ),
                    subtitle: Text(_subtitle(l10n, member)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _openEditor(member),
                  ),
              ],
              if (_staff.canInvite)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    key: const ValueKey('business-live-staff-add'),
                    onPressed: () => _openEditor(null),
                    icon: const Icon(Icons.person_add_alt),
                    label: Text(l10n.businessLiveStaffAdd),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
