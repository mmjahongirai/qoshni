import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';
import 'package:qoshni/features/platform_admin/staff_api.dart';
import 'package:qoshni/features/platform_admin/staff_list.dart';
import 'package:qoshni/features/platform_admin/staff_page.dart';

final _phone = RegExp(r'^\+[1-9][0-9]{7,14}$');
final _orderId = RegExp(r'^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$');

/// Finds a person by phone, an order by number, or a business by name.
class StaffSearch extends StatefulWidget {
  const StaffSearch({required this.api, super.key});

  final StaffApi api;

  @override
  State<StaffSearch> createState() => _StaffSearchState();
}

class _StaffSearchState extends State<StaffSearch>
    with AutomaticKeepAliveClientMixin {
  final _query = TextEditingController();
  bool _busy = false;
  String? _message;
  StaffUser? _user;
  List<StaffBusiness> _businesses = const [];
  List<StaffOrder> _orders = const [];

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _message = null;
      _orders = const [];
    });
    String? message;
    try {
      await action();
    } on ApiFailure {
      message = l10n.staffLoadFailed;
    }
    if (mounted) {
      setState(() {
        _busy = false;
        _message = message ?? _message;
      });
    }
  }

  void _search() {
    final l10n = AppLocalizations.of(context);
    final text = _query.text.trim();
    final phone = text.replaceAll(RegExp(r'[\s()-]'), '');
    _user = null;
    _businesses = const [];
    if (_orderId.hasMatch(text)) {
      _run(() async {
        _orders = await widget.api.orders(orderId: text);
        _message = _orders.isEmpty ? l10n.staffNothingFound : null;
      });
    } else if (_phone.hasMatch(phone)) {
      _run(() async {
        final user = _user = await widget.api.findUser(phone);
        if (user == null) {
          _message = l10n.staffNothingFound;
          return;
        }
        _businesses = user.businesses;
        _orders = await widget.api.orders(buyerId: user.userId);
      });
    } else if (text.length >= 2) {
      _run(() async {
        _businesses = await widget.api.findBusinesses(text);
        _message = _businesses.isEmpty ? l10n.staffNothingFound : null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context);
    final titles = Theme.of(context).textTheme.titleMedium;
    return ListView(
      padding: responsivePagePadding(context),
      children: [
        TextField(
          controller: _query,
          onSubmitted: (_) => _search(),
          decoration: InputDecoration(
            labelText: l10n.staffSearchLabel,
            helperText: l10n.staffSearchHint,
            helperMaxLines: 3,
            suffixIcon: IconButton(
              tooltip: l10n.staffTabSearch,
              onPressed: _search,
              icon: const Icon(Icons.search_rounded),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (_busy) const LinearProgressIndicator(),
        if (_message case final message?) Text(message),
        if (_user case final user?)
          StaffCard(
            children: [
              Text(user.name ?? user.phone, style: titles),
              SelectableText(user.phone),
              Text('${user.status} · ${l10n.staffOrderCount(user.orderCount)}'),
            ],
          ),
        for (final business in _businesses)
          StaffCard(
            children: [
              Text(business.title ?? business.applicationId, style: titles),
              Text(kycStatusLabel(l10n, business.status)),
              TextButton(
                onPressed: () => _run(() async {
                  _orders = await widget.api
                      .orders(applicationId: business.applicationId);
                  _message = _orders.isEmpty ? l10n.staffEmpty : null;
                }),
                child: Text(l10n.staffShowOrders),
              ),
            ],
          ),
        for (final order in _orders)
          StaffCard(
            children: [
              Text(order.businessTitle ?? order.id, style: titles),
              SelectableText(l10n.staffOrderNumber(order.id)),
              Text(order.state),
              Text(order.lines.join(', ')),
              Text(
                '${formatUzsGrouped(order.totalMinor, l10n.localeName)} · '
                '${staffTime(l10n, order.createdAt)}',
              ),
            ],
          ),
        if (_orders.length >= staffListLimit)
          Text(l10n.staffFirstRows(staffListLimit)),
      ],
    );
  }
}
