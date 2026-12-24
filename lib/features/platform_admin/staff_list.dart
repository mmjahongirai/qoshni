import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/features/platform_admin/staff_api.dart';

/// Runs a staff action, then reads the list again so it shows what is true.
typedef StaffRun = Future<void> Function(Future<void> Function() action);

/// One queue: loads, shows cards, reloads after each action.
class StaffList<T> extends StatefulWidget {
  const StaffList({required this.load, required this.card, super.key});

  final Future<List<T>> Function() load;
  final List<Widget> Function(BuildContext context, T item, StaffRun run) card;

  @override
  State<StaffList<T>> createState() => _StaffListState<T>();
}

class _StaffListState<T> extends State<StaffList<T>> {
  List<T>? _items;
  bool _busy = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _busy = true);
    List<T>? items;
    try {
      items = await widget.load();
    } on ApiFailure {
      items = null;
    }
    if (mounted) {
      setState(() {
        _items = items ?? _items;
        _failed = items == null;
        _busy = false;
      });
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).staffActionFailed;
    setState(() => _busy = true);
    try {
      await action();
    } on ApiFailure {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
    if (mounted) {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = _items;
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: responsivePagePadding(context),
        children: [
          if (_busy) const LinearProgressIndicator(),
          if (_failed) ...[
            Text(l10n.staffLoadFailed),
            TextButton(onPressed: _load, child: Text(l10n.reviewsRetry)),
          ],
          if (items != null && items.isEmpty) Text(l10n.staffEmpty),
          for (final item in items ?? const <Never>[])
            StaffCard(children: widget.card(context, item, _run)),
          if ((items?.length ?? 0) >= staffListLimit)
            Text(l10n.staffFirstRows(staffListLimit)),
        ],
      ),
    );
  }
}

class StaffCard extends StatelessWidget {
  const StaffCard({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => AppSurfaceCard(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      );
}
