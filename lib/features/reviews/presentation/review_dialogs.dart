import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/reviews/domain/shop_review.dart';

String reportReasonLabel(AppLocalizations l10n, ReportReason reason) =>
    switch (reason) {
      ReportReason.spam => l10n.reportReasonSpam,
      ReportReason.abuse => l10n.reportReasonAbuse,
      ReportReason.falseInformation => l10n.reportReasonFalse,
      ReportReason.prohibitedGoods => l10n.reportReasonProhibited,
      ReportReason.fraud => l10n.reportReasonFraud,
      ReportReason.personalData => l10n.reportReasonPersonalData,
      ReportReason.other => l10n.reportReasonOther,
    };

/// What the person typed, or null when there is nothing to send.
String? _typed(TextEditingController controller) {
  final text = controller.text.trim();
  return text.isEmpty ? null : text;
}

/// Asks for 1 to 5 stars and an optional text; null when closed.
Future<({int rating, String? text})?> askForReview(BuildContext context) =>
    showDialog(context: context, builder: (_) => const _RateDialog());

class _RateDialog extends StatefulWidget {
  const _RateDialog();

  @override
  State<_RateDialog> createState() => _RateDialogState();
}

class _RateDialogState extends State<_RateDialog> {
  final _text = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.reviewDialogTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            child: Row(
              children: [
                for (var star = 1; star <= 5; star++)
                  IconButton(
                    key: ValueKey('review-star-$star'),
                    tooltip: l10n.reviewStars(star),
                    isSelected: star <= _rating,
                    onPressed: () => setState(() => _rating = star),
                    icon: const Icon(Icons.star_outline_rounded, size: 36),
                    selectedIcon: const Icon(Icons.star_rounded, size: 36),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _text,
            maxLength: reviewTextMaxLength,
            minLines: 2,
            maxLines: 5,
            decoration: InputDecoration(labelText: l10n.reviewTextLabel),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.reviewCancel),
        ),
        FilledButton(
          onPressed: _rating == 0
              ? null
              : () => Navigator.of(context)
                  .pop((rating: _rating, text: _typed(_text))),
          child: Text(l10n.reviewSend),
        ),
      ],
    );
  }
}

/// Asks for an answer to someone; null when closed or empty.
Future<String?> askForReply(
  BuildContext context, {
  required String title,
  required String hint,
  String? current,
  int maxLength = reviewTextMaxLength,
}) =>
    showDialog(
      context: context,
      builder: (_) => _ReplyDialog(
        title: title,
        hint: hint,
        current: current,
        maxLength: maxLength,
      ),
    );

class _ReplyDialog extends StatefulWidget {
  const _ReplyDialog({
    required this.title,
    required this.hint,
    required this.maxLength,
    this.current,
  });

  final String title;
  final String hint;
  final int maxLength;
  final String? current;

  @override
  State<_ReplyDialog> createState() => _ReplyDialogState();
}

class _ReplyDialogState extends State<_ReplyDialog> {
  late final _text = TextEditingController(text: widget.current);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(widget.title),
      content: TextField(
        controller: _text,
        autofocus: true,
        maxLength: widget.maxLength,
        minLines: 2,
        maxLines: 5,
        decoration: InputDecoration(helperText: widget.hint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.reviewCancel),
        ),
        ListenableBuilder(
          listenable: _text,
          builder: (context, _) => FilledButton(
            onPressed: _typed(_text) == null
                ? null
                : () => Navigator.of(context).pop(_typed(_text)),
            child: Text(l10n.reviewSend),
          ),
        ),
      ],
    );
  }
}

/// Asks why, sends the report and says how it went.
Future<void> reportToModerators(
  BuildContext context, {
  required ReviewRepository repository,
  required String? accessToken,
  required ReportTarget target,
  required String targetId,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  void say(String message) =>
      messenger.showSnackBar(SnackBar(content: Text(message)));

  if (accessToken == null || accessToken.isEmpty) {
    say(l10n.reportSignIn);
    return;
  }
  final answer = await askForReason(context, title: l10n.reportTitle);
  if (answer == null) {
    return;
  }
  try {
    await repository.report(
      accessToken: accessToken,
      target: target,
      targetId: targetId,
      reason: answer.reason,
      text: answer.text,
    );
    say(l10n.reportSent);
  } on ReviewFailure catch (error) {
    say(error.statusCode == 429 ? l10n.reportTooMany : l10n.reportFailed);
  }
}

typedef ReasonAnswer = ({ReportReason reason, String? text});

/// Asks for a reason and an optional text; null when closed.
Future<ReasonAnswer?> askForReason(
  BuildContext context, {
  required String title,
  ReportReason? initial,
}) =>
    showDialog(
      context: context,
      builder: (_) => _ReportDialog(title: title, initial: initial),
    );

class _ReportDialog extends StatefulWidget {
  const _ReportDialog({required this.title, this.initial});

  final String title;
  final ReportReason? initial;

  @override
  State<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<_ReportDialog> {
  final _text = TextEditingController();
  late ReportReason? _reason = widget.initial;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final reason = _reason;
    return AlertDialog(
      scrollable: true,
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<ReportReason>(
            initialValue: _reason,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.reportReasonLabel),
            items: [
              for (final option in ReportReason.values)
                DropdownMenuItem(
                  value: option,
                  child: Text(
                    reportReasonLabel(l10n, option),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) => setState(() => _reason = value),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _text,
            maxLength: reviewTextMaxLength,
            minLines: 2,
            maxLines: 5,
            decoration: InputDecoration(labelText: l10n.reportTextLabel),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.reviewCancel),
        ),
        FilledButton(
          onPressed: reason == null
              ? null
              : () => Navigator.of(context)
                  .pop((reason: reason, text: _typed(_text))),
          child: Text(l10n.reviewSend),
        ),
      ],
    );
  }
}
