import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/platform_admin/staff_api.dart';
import 'package:qoshni/features/platform_admin/staff_list.dart';
import 'package:qoshni/features/platform_admin/staff_search.dart';
import 'package:qoshni/features/platform_admin/staff_second_factor.dart';
import 'package:qoshni/features/reviews/presentation/review_dialogs.dart';
import 'package:qoshni/features/support/support_ticket.dart';

String staffTime(AppLocalizations l10n, DateTime time) =>
    DateFormat.yMMMd(l10n.localeName).add_Hm().format(time);

/// Staff screens, opened by address. Tabs follow the roles the server gave.
class StaffPage extends StatefulWidget {
  const StaffPage({super.key, this.api});

  /// Injected in tests.
  final StaffApi? api;

  @override
  State<StaffPage> createState() => _StaffPageState();
}

class _StaffPageState extends State<StaffPage> {
  late final StaffApi _api = widget.api ?? getIt<StaffApi>();
  late Future<(Set<StaffRole>, SecondFactorStatus?)> _access = _load();

  Future<(Set<StaffRole>, SecondFactorStatus?)> _load() async {
    final roles = await _api.myRoles();
    return (roles, roles.isEmpty ? null : await _api.secondFactor());
  }

  void _reload() => setState(() {
        _access = _load();
      });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FutureBuilder(
      future: _access,
      builder: (context, answer) {
        if (answer.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final (roles, factor) =
            answer.data ?? (const <StaffRole>{}, null);
        if (factor != null && factor.required && !factor.verified) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.staffTitle)),
            body: StaffSecondFactor(
              api: _api,
              connected: factor.connected,
              onVerified: _reload,
            ),
          );
        }
        final signedOut = answer.error is ApiFailure &&
            (answer.error! as ApiFailure).statusCode == 401;
        final tabs = [
          if (roles.contains(StaffRole.onboardingReviewer))
            (l10n.staffTabApplications, _applications()),
          if (roles.contains(StaffRole.moderator)) ...[
            (l10n.staffTabReports, _reports()),
            (l10n.staffTabAudit, _audit()),
          ],
          if (roles.contains(StaffRole.support)) ...[
            (l10n.staffTabTickets, _tickets()),
            (l10n.staffTabSearch, StaffSearch(api: _api)),
          ],
        ];
        if (tabs.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.staffTitle)),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    signedOut
                        ? l10n.staffSignIn
                        : answer.hasError
                            ? l10n.staffLoadFailed
                            : l10n.staffNoRole,
                    textAlign: TextAlign.center,
                  ),
                  TextButton(
                    onPressed: _reload,
                    child: Text(l10n.reviewsRetry),
                  ),
                ],
              ),
            ),
          );
        }
        return DefaultTabController(
          length: tabs.length,
          child: Scaffold(
            appBar: AppBar(
              leading: context.canPop()
                  ? BackButton(onPressed: () => context.pop())
                  : null,
              title: Text(l10n.staffTitle),
              bottom: TabBar(
                isScrollable: true,
                tabs: [for (final (title, _) in tabs) Tab(text: title)],
              ),
            ),
            body: SafeArea(
              child: TabBarView(
                children: [
                  for (final (_, view) in tabs)
                    Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 900),
                        child: view,
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _applications() => StaffList(
        load: _api.applications,
        card: (context, KycApplication item, run) {
          final l10n = AppLocalizations.of(context);
          return [
            Text(
              item.title ?? item.id,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(kycStatusLabel(l10n, item.status)),
            for (final (label, value) in [
              (l10n.staffLegalName, item.legalName),
              (l10n.staffRegistrationId, item.registrationId),
              (l10n.staffTaxId, item.taxId),
              (l10n.staffEmail, item.email),
            ])
              if (value != null) SelectableText('$label: $value'),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final action in KycAction.values)
                  if (action.from == item.status)
                    TextButton(
                      onPressed: () async {
                        KycRejection? rejection;
                        if (action == KycAction.reject) {
                          rejection = await _askRejection(context);
                          if (rejection == null) {
                            return;
                          }
                        } else if (!await _confirm(
                          context,
                          '${kycActionLabel(l10n, action)}: '
                          '${item.title ?? item.id}',
                        )) {
                          return;
                        }
                        await run(
                          () => _api.decideApplication(
                            item.id,
                            action,
                            rejection: rejection,
                          ),
                        );
                      },
                      child: Text(kycActionLabel(l10n, action)),
                    ),
              ],
            ),
          ];
        },
      );

  Widget _reports() => StaffList(
        load: _api.openReports,
        card: (context, StaffReport report, run) {
          final l10n = AppLocalizations.of(context);
          final review = report.review;
          Future<void> decide(
            Future<void> Function(ReasonAnswer answer) send,
          ) async {
            final answer = await askForReason(
              context,
              title: l10n.staffDecisionReason,
              initial: report.reason,
            );
            if (answer != null) {
              await run(() => send(answer));
            }
          }

          return [
            Text(
              reportReasonLabel(l10n, report.reason),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              [
                staffTime(l10n, report.createdAt),
                ?report.businessTitle,
              ].join(' · '),
            ),
            if (report.text case final text?) Text(text),
            if (review != null)
              Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Text(
                  [l10n.reviewStars(review.rating), ?review.text].join('\n'),
                ),
              ),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                if (review != null && !review.hidden)
                  TextButton(
                    onPressed: () => decide(
                      (answer) => _api.hideReview(
                        review.reviewId,
                        answer.reason,
                        answer.text,
                      ),
                    ),
                    child: Text(l10n.staffHideReview),
                  )
                else
                  TextButton(
                    onPressed: () => decide(
                      (answer) => _api.decideReport(
                        report.id,
                        answer.reason,
                        answer.text,
                        justified: true,
                      ),
                    ),
                    child: Text(l10n.staffReportJustified),
                  ),
                TextButton(
                  onPressed: () => decide(
                    (answer) => _api.decideReport(
                      report.id,
                      answer.reason,
                      answer.text,
                      justified: false,
                    ),
                  ),
                  child: Text(l10n.staffReportDismiss),
                ),
              ],
            ),
          ];
        },
      );

  Widget _tickets() => StaffList(
        load: _api.openTickets,
        card: (context, SupportTicket ticket, run) {
          final l10n = AppLocalizations.of(context);
          return [
            Text(
              '${ticket.category.label(l10n)} · '
              '${staffTime(l10n, ticket.createdAt)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            SelectableText(ticket.text),
            if (ticket.orderId case final orderId?)
              SelectableText(l10n.staffOrderNumber(orderId)),
            TextButton(
              onPressed: () async {
                final text = await askForReply(
                  context,
                  title: l10n.staffAnswerTitle,
                  hint: l10n.staffAnswerHint,
                  maxLength: supportTextMaxLength,
                );
                if (text != null) {
                  await run(() => _api.answerTicket(ticket.ticketId, text));
                }
              },
              child: Text(l10n.reviewReply),
            ),
          ];
        },
      );

  Widget _audit() => StaffList(
        load: _api.auditEvents,
        card: (context, AuditEvent event, _) => [
          Text(
            '${event.action} · ${event.reason}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(staffTime(AppLocalizations.of(context), event.createdAt)),
          SelectableText('${event.actorId} → ${event.targetId}'),
          if (event.note case final note?) Text(note),
        ],
      );
}

String kycStatusLabel(AppLocalizations l10n, String status) => switch (status) {
      'draft' => l10n.staffStatusDraft,
      'submitted' => l10n.staffStatusSubmitted,
      'under_review' => l10n.staffStatusUnderReview,
      'verified' => l10n.staffStatusVerified,
      'rejected' => l10n.staffStatusRejected,
      'suspended' => l10n.staffStatusSuspended,
      _ => status,
    };

String kycActionLabel(AppLocalizations l10n, KycAction action) =>
    switch (action) {
      KycAction.beginReview => l10n.staffBeginReview,
      KycAction.verify => l10n.staffVerify,
      KycAction.reject => l10n.staffReject,
      KycAction.suspend => l10n.staffSuspend,
      KycAction.reinstate => l10n.staffReinstate,
    };

Future<bool> _confirm(BuildContext context, String what) async {
  final l10n = AppLocalizations.of(context);
  final yes = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(what),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.reviewCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.staffConfirm),
        ),
      ],
    ),
  );
  return yes ?? false;
}

Future<KycRejection?> _askRejection(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return showDialog<KycRejection>(
    context: context,
    builder: (context) => SimpleDialog(
      title: Text(l10n.staffRejectReason),
      children: [
        for (final reason in KycRejection.values)
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(reason),
            child: Text(
              switch (reason) {
                KycRejection.incomplete => l10n.staffRejectIncomplete,
                KycRejection.mismatch => l10n.staffRejectMismatch,
                KycRejection.jurisdiction => l10n.staffRejectJurisdiction,
                KycRejection.policy => l10n.staffRejectPolicy,
                KycRejection.other => l10n.reportReasonOther,
              },
            ),
          ),
      ],
    ),
  );
}
