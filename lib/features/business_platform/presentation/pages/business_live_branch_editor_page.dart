import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/domain/live_branches/live_branch.dart';
import 'package:qoshni/features/business_platform/presentation/business_branch_weekday_labels.dart';
import 'package:qoshni/features/business_platform/presentation/widgets/business_live_branches_section.dart';
import 'package:qoshni/features/location/presentation/map_point_field.dart';

final _phonePattern = RegExp(r'^\+998\d{9}$');
final _phoneSeparators = RegExp(r'[\s\-()]');

/// Spaces, dashes and brackets removed, as the server does.
String compactPhone(String raw) => raw.replaceAll(_phoneSeparators, '');

/// Adds a branch, or edits one, together with its weekly hours.
///
/// Exception days already on the server are kept as they are.
class BusinessLiveBranchEditorPage extends StatefulWidget {
  const BusinessLiveBranchEditorPage({
    super.key,
    required this.controller,
    this.branch,
  });

  final BusinessLiveBranchesController controller;
  final LiveBranch? branch;

  @override
  State<BusinessLiveBranchEditorPage> createState() =>
      _BusinessLiveBranchEditorPageState();
}

class _BusinessLiveBranchEditorPageState
    extends State<BusinessLiveBranchEditorPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _city;
  late final TextEditingController _address;
  late final TextEditingController _landmark;
  late final TextEditingController _phone;
  late final TextEditingController _point;
  late LiveBranchStatus _status;
  late List<LiveWeekdayHours> _week;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    final branch = widget.branch;
    _name = TextEditingController(text: branch?.name ?? '');
    _city = TextEditingController(text: branch?.city ?? '');
    _address = TextEditingController(text: branch?.addressText ?? '');
    _landmark = TextEditingController(text: branch?.landmark ?? '');
    _phone = TextEditingController(text: branch?.phone ?? '');
    _point = TextEditingController(
      text: switch ((branch?.latitude, branch?.longitude)) {
        (final latitude?, final longitude?) =>
          formatMapPoint(latitude, longitude),
        _ => '',
      },
    );
    _status = branch?.status ?? LiveBranchStatus.active;
    _week = branch != null && branch.hasHours
        ? [...branch.weeklyHours]
        : defaultLiveWeek();
  }

  @override
  void dispose() {
    _name.dispose();
    _city.dispose();
    _address.dispose();
    _landmark.dispose();
    _phone.dispose();
    _point.dispose();
    super.dispose();
  }

  String? _required(String? value, AppLocalizations l10n) {
    return (value ?? '').trim().isEmpty ? l10n.businessLiveBranchRequired : null;
  }

  bool get _hoursValid =>
      _week.every((day) => day.isClosed || day.opensAt != day.closesAt);

  Future<void> _pickTime(int index, {required bool opening}) async {
    final day = _week[index];
    final current = (opening ? day.opensAt : day.closesAt) ?? '09:00';
    final parts = current.split(':');
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      ),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked == null || !mounted) {
      return;
    }
    final text = '${picked.hour.toString().padLeft(2, '0')}:'
        '${picked.minute.toString().padLeft(2, '0')}';
    setState(() {
      _week[index] = opening
          ? day.copyWith(opensAt: text)
          : day.copyWith(closesAt: text);
    });
  }

  void _toggleDayOff(int index, bool dayOff) {
    final day = _week[index];
    setState(() {
      _week[index] = LiveWeekdayHours(
        weekday: day.weekday,
        isClosed: dayOff,
        opensAt: dayOff ? null : (day.opensAt ?? '09:00'),
        closesAt: dayOff ? null : (day.closesAt ?? '18:00'),
      );
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false) || !_hoursValid) {
      setState(() {});
      return;
    }
    final point = parseMapPoint(_point.text);
    final saved = await widget.controller.save(
      branchId: widget.branch?.branchId,
      draft: LiveBranchDraft(
        name: _name.text,
        city: _city.text,
        addressText: _address.text,
        landmark: _landmark.text,
        phone: compactPhone(_phone.text),
        latitude: point?.latitude,
        longitude: point?.longitude,
        status: _status,
      ),
      weekly: _week,
      exceptions: widget.branch?.hourExceptions ?? const [],
    );
    if (!mounted) {
      return;
    }
    if (saved == null) {
      setState(() => _failed = true);
      return;
    }
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text(l10n.businessLiveBranchSaved)),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.branch == null
              ? l10n.businessLiveBranchNewTitle
              : l10n.businessLiveBranchEditTitle,
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              TextFormField(
                key: const ValueKey('live-branch-name'),
                controller: _name,
                maxLength: 80,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveBranchNameLabel,
                ),
                validator: (v) => _required(v, l10n),
              ),
              TextFormField(
                key: const ValueKey('live-branch-city'),
                controller: _city,
                maxLength: 64,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveBranchCityLabel,
                ),
                validator: (v) => _required(v, l10n),
              ),
              TextFormField(
                key: const ValueKey('live-branch-address'),
                controller: _address,
                maxLength: 256,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveBranchAddressLabel,
                ),
                validator: (v) => _required(v, l10n),
              ),
              TextFormField(
                key: const ValueKey('live-branch-landmark'),
                controller: _landmark,
                maxLength: 128,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveBranchLandmarkLabel,
                ),
              ),
              TextFormField(
                key: const ValueKey('live-branch-phone'),
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveBranchPhoneLabel,
                  hintText: '+998 90 123 45 67',
                ),
                validator: (value) {
                  final compact = compactPhone(value ?? '');
                  if (compact.isEmpty || _phonePattern.hasMatch(compact)) {
                    return null;
                  }
                  return l10n.businessLiveBranchPhoneInvalid;
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              MapPointField(controller: _point, required: false),
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<LiveBranchStatus>(
                key: const ValueKey('live-branch-status'),
                initialValue: _status,
                decoration: InputDecoration(
                  labelText: l10n.businessLiveBranchStatusLabel,
                ),
                items: [
                  for (final status in LiveBranchStatus.values)
                    DropdownMenuItem(
                      value: status,
                      child: Text(liveBranchStatusLabel(l10n, status)),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _status = value);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                l10n.businessLiveBranchHoursTitle,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                l10n.businessLiveBranchHoursHint,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              if (!_hoursValid)
                Text(
                  l10n.businessLiveBranchSameTimes,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.error,
                  ),
                ),
              for (var i = 0; i < _week.length; i++)
                _DayRow(
                  key: ValueKey('live-branch-day-${_week[i].weekday}'),
                  label: branchWeekdayLabel(l10n, _week[i].weekday),
                  dayOffLabel: l10n.businessLiveBranchDayOff,
                  hours: _week[i],
                  onDayOff: (value) => _toggleDayOff(i, value),
                  onOpens: () => _pickTime(i, opening: true),
                  onCloses: () => _pickTime(i, opening: false),
                ),
              const SizedBox(height: AppSpacing.md),
              if (_failed)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    l10n.businessLiveBranchSaveFailed,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    ),
                  ),
                ),
              ListenableBuilder(
                listenable: widget.controller,
                builder: (context, _) => FilledButton(
                  key: const ValueKey('live-branch-save'),
                  onPressed: widget.controller.saving ? null : _save,
                  child: Text(l10n.businessLiveBranchSave),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({
    super.key,
    required this.label,
    required this.dayOffLabel,
    required this.hours,
    required this.onDayOff,
    required this.onOpens,
    required this.onCloses,
  });

  final String label;
  final String dayOffLabel;
  final LiveWeekdayHours hours;
  final ValueChanged<bool> onDayOff;
  final VoidCallback onOpens;
  final VoidCallback onCloses;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          SizedBox(width: 96, child: Text(label)),
          if (hours.isClosed)
            Expanded(child: Text(dayOffLabel))
          else ...[
            TextButton(onPressed: onOpens, child: Text(hours.opensAt ?? '')),
            const Text('–'),
            TextButton(onPressed: onCloses, child: Text(hours.closesAt ?? '')),
            const Spacer(),
          ],
          Tooltip(
            message: dayOffLabel,
            child: Switch(
              value: !hours.isClosed,
              onChanged: (open) => onDayOff(!open),
            ),
          ),
        ],
      ),
    );
  }
}
