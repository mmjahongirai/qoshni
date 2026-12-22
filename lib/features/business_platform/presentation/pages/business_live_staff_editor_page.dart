import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/business_platform/application/business_live_staff_controller.dart';
import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';
import 'package:qoshni/features/business_platform/presentation/pages/business_live_branch_editor_page.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_staff_section.dart';

final _phonePattern = RegExp(r'^\+998\d{9}$');

/// Invites someone by phone, or changes one member's role and branches.
class BusinessLiveStaffEditorPage extends StatefulWidget {
  const BusinessLiveStaffEditorPage({
    super.key,
    required this.controller,
    this.member,
  });

  final BusinessLiveStaffController controller;
  final LiveStaffMember? member;

  @override
  State<BusinessLiveStaffEditorPage> createState() =>
      _BusinessLiveStaffEditorPageState();
}

class _BusinessLiveStaffEditorPageState
    extends State<BusinessLiveStaffEditorPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _phone;
  late BusinessMemberRole _role;
  late bool _allBranches;
  late Set<String> _branchIds;
  String? _error;

  @override
  void initState() {
    super.initState();
    final member = widget.member;
    _phone = TextEditingController(text: member?.phone ?? '+998');
    _role = member?.role ?? BusinessMemberRole.operator;
    _allBranches = member?.branchIds == null;
    _branchIds = {...?member?.branchIds};
  }

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  String _failureText(AppLocalizations l10n) {
    return switch (widget.controller.failure?.serverCode) {
      'staff_exists' => l10n.businessLiveStaffExists,
      'staff_is_owner' => l10n.businessLiveStaffIsOwner,
      'staff_limit_reached' => l10n.businessLiveStaffLimit,
      _ => l10n.businessLiveStaffSaveFailed,
    };
  }

  void _finish(bool done, String message) {
    if (!mounted) {
      return;
    }
    if (!done) {
      setState(() => _error = _failureText(AppLocalizations.of(context)));
      return;
    }
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(message)));
    Navigator.of(context).pop();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    if (!_allBranches && _branchIds.isEmpty) {
      setState(() => _error = l10n.businessLiveStaffPickBranch);
      return;
    }
    setState(() => _error = null);
    final branchIds = _allBranches ? null : _branchIds.toList();
    final member = widget.member;
    final saved = member == null
        ? await widget.controller.invite(
            phone: compactPhone(_phone.text),
            role: _role,
            branchIds: branchIds,
          )
        : await widget.controller.update(
            staffId: member.staffId,
            role: _role,
            branchIds: branchIds,
          );
    _finish(
      saved,
      member == null
          ? l10n.businessLiveStaffInviteSaved
          : l10n.businessLiveStaffSaved,
    );
  }

  Future<void> _remove(LiveStaffMember member) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.businessLiveStaffRemoveTitle),
        content: Text(l10n.businessLiveStaffRemoveBody(member.phone)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.businessLiveStaffCancel),
          ),
          FilledButton(
            key: const ValueKey('live-staff-remove-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.businessLiveStaffRemove),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    _finish(
      await widget.controller.remove(member.staffId),
      l10n.businessLiveStaffRemoved,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final member = widget.member;
    final branches = widget.controller.branches.branches;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          member == null
              ? l10n.businessLiveStaffAdd
              : l10n.businessLiveStaffEditTitle,
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              TextFormField(
                key: const ValueKey('live-staff-phone'),
                controller: _phone,
                enabled: member == null,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveStaffPhoneLabel,
                  hintText: '+998 90 123 45 67',
                  helperText:
                      member == null ? l10n.businessLiveStaffPhoneHelp : null,
                  helperMaxLines: 3,
                ),
                validator: (value) =>
                    _phonePattern.hasMatch(compactPhone(value ?? ''))
                        ? null
                        : l10n.businessLiveBranchPhoneInvalid,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<BusinessMemberRole>(
                key: const ValueKey('live-staff-role'),
                initialValue: _role,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveStaffRoleLabel,
                ),
                items: [
                  for (final role in const [
                    BusinessMemberRole.operator,
                    BusinessMemberRole.manager,
                  ])
                    DropdownMenuItem(
                      value: role,
                      child: Text(liveStaffRoleLabel(l10n, role)),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _role = value);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                _role == BusinessMemberRole.manager
                    ? l10n.businessLiveStaffManagerHint
                    : l10n.businessLiveStaffOperatorHint,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SwitchListTile(
                key: const ValueKey('live-staff-all-branches'),
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.businessLiveStaffAllBranches),
                value: _allBranches,
                // Without branches there is nothing to limit to.
                onChanged: branches.isEmpty && _allBranches
                    ? null
                    : (value) => setState(() => _allBranches = value),
              ),
              if (!_allBranches) ...[
                Text(
                  l10n.businessLiveStaffBranchHint,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                for (final branch in branches)
                  CheckboxListTile(
                    key: ValueKey('live-staff-branch-${branch.branchId}'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(branch.name),
                    value: _branchIds.contains(branch.branchId),
                    onChanged: (value) => setState(() {
                      if (value ?? false) {
                        _branchIds.add(branch.branchId);
                      } else {
                        _branchIds.remove(branch.branchId);
                      }
                    }),
                  ),
              ],
              const SizedBox(height: AppSpacing.md),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    _error!,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    ),
                  ),
                ),
              ListenableBuilder(
                listenable: widget.controller,
                builder: (context, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FilledButton(
                      key: const ValueKey('live-staff-save'),
                      onPressed: widget.controller.saving ? null : _save,
                      child: Text(
                        member == null
                            ? l10n.businessLiveStaffInvite
                            : l10n.businessLiveBranchSave,
                      ),
                    ),
                    if (member != null)
                      TextButton(
                        key: const ValueKey('live-staff-remove'),
                        onPressed: widget.controller.saving
                            ? null
                            : () => _remove(member),
                        child: Text(
                          member.isActive
                              ? l10n.businessLiveStaffRemove
                              : l10n.businessLiveStaffWithdraw,
                          style: TextStyle(color: colorScheme.error),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
