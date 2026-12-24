import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/support/ask_support.dart';
import 'package:qoshni/features/support/support_ticket.dart';

/// Common questions, and the person's own questions to support.
class HelpPage extends StatefulWidget {
  const HelpPage({super.key, this.repository});

  /// Injected in tests.
  final SupportRepository? repository;

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  late final SupportRepository _repository =
      widget.repository ?? getIt<SupportRepository>();

  /// Null until loaded.
  List<SupportTicket>? _tickets;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!_repository.isSignedIn) {
      return;
    }
    List<SupportTicket>? tickets;
    try {
      tickets = await _repository.myTickets();
    } on ApiFailure {
      tickets = null;
    }
    if (mounted) {
      setState(() {
        _tickets = tickets ?? _tickets;
        _failed = tickets == null;
      });
    }
  }

  Future<void> _ask() async {
    if (await askSupport(context, repository: _repository)) {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final tickets = _tickets;
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(l10n.helpTitle),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: responsivePagePadding(context),
              children: [
                for (final (question, answer) in [
                  (l10n.helpCancelQuestion, l10n.helpCancelAnswer),
                  (l10n.helpPayQuestion, l10n.helpPayAnswer),
                  (l10n.helpDeliveryQuestion, l10n.helpDeliveryAnswer),
                  (l10n.helpExpiredQuestion, l10n.helpExpiredAnswer),
                ])
                  ExpansionTile(
                    title: Text(question),
                    childrenPadding: const EdgeInsets.all(AppSpacing.md),
                    expandedAlignment: Alignment.centerLeft,
                    children: [Text(answer)],
                  ),
                const SizedBox(height: AppSpacing.md),
                FilledButton.icon(
                  onPressed: _ask,
                  icon: const Icon(Icons.support_agent_rounded),
                  label: Text(l10n.supportAsk),
                ),
                const SizedBox(height: AppSpacing.md),
                if (_failed) ...[
                  Text(l10n.supportLoadFailed),
                  TextButton(onPressed: _load, child: Text(l10n.reviewsRetry)),
                ],
                if (tickets != null && tickets.isNotEmpty) ...[
                  Text(l10n.supportMine, style: textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  for (final ticket in tickets)
                    AppSurfaceCard(
                      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${ticket.category.label(l10n)} · '
                            '${DateFormat.yMMMd(l10n.localeName).add_Hm().format(ticket.createdAt)}',
                            style: textTheme.bodySmall,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(ticket.text),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            ticket.answerText == null
                                ? l10n.supportWaiting
                                : l10n.supportAnswer(ticket.answerText!),
                            style: textTheme.titleSmall,
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
