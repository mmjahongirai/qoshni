import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/business_platform/application/staff_invitations_controller.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_staff_section.dart';

/// Offers to join a business. Hidden when there are none.
class StaffInvitationsSection extends StatefulWidget {
  const StaffInvitationsSection({super.key, this.controller});

  final StaffInvitationsController? controller;

  @override
  State<StaffInvitationsSection> createState() =>
      _StaffInvitationsSectionState();
}

class _StaffInvitationsSectionState extends State<StaffInvitationsSection> {
  StaffInvitationsController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ??
        (getIt.isRegistered<StaffInvitationsController>()
            ? getIt<StaffInvitationsController>()
            : null);
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller?.load());
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final invitation in controller.invitations)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: AppSurfaceCard(
                child: Column(
                  key: ValueKey('staff-invitation-${invitation.invitationId}'),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.staffInvitationTitle(invitation.businessName),
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.staffInvitationRole(
                        liveStaffRoleLabel(l10n, invitation.role),
                      ),
                      style: textTheme.bodyMedium,
                    ),
                    if (controller.answerFailed)
                      Text(
                        l10n.staffInvitationFailed,
                        style: textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton(
                            key: ValueKey(
                              'staff-invitation-accept-${invitation.invitationId}',
                            ),
                            onPressed: controller.answering
                                ? null
                                : () => controller.answer(
                                      invitation.invitationId,
                                      accept: true,
                                    ),
                            child: Text(l10n.staffInvitationAccept),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: OutlinedButton(
                            key: ValueKey(
                              'staff-invitation-decline-${invitation.invitationId}',
                            ),
                            onPressed: controller.answering
                                ? null
                                : () => controller.answer(
                                      invitation.invitationId,
                                      accept: false,
                                    ),
                            child: Text(l10n.staffInvitationDecline),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
