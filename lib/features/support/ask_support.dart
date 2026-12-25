import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/support/support_ticket.dart';

/// Asks for the question, sends it and says how it went. True when sent.
Future<bool> askSupport(
  BuildContext context, {
  required SupportRepository repository,
  String? orderId,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  void say(String message) =>
      messenger.showSnackBar(SnackBar(content: Text(message)));

  if (!repository.isSignedIn) {
    say(l10n.supportSignIn);
    return false;
  }
  final question = await showDialog<({SupportCategory category, String text})>(
    context: context,
    builder: (_) => _AskDialog(aboutOrder: orderId != null),
  );
  if (question == null) {
    return false;
  }
  try {
    await repository.ask(
      category: question.category,
      text: question.text,
      orderId: orderId,
    );
    say(l10n.supportSent);
    return true;
  } on ApiFailure catch (error) {
    say(error.statusCode == 429 ? l10n.supportTooMany : l10n.supportFailed);
    return false;
  }
}

class _AskDialog extends StatefulWidget {
  const _AskDialog({required this.aboutOrder});

  final bool aboutOrder;

  @override
  State<_AskDialog> createState() => _AskDialogState();
}

class _AskDialogState extends State<_AskDialog> {
  final _text = TextEditingController();
  late SupportCategory? _category =
      widget.aboutOrder ? SupportCategory.order : null;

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
      title: Text(l10n.supportAsk),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<SupportCategory>(
            initialValue: _category,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.supportCategoryLabel),
            items: [
              for (final category in SupportCategory.values)
                DropdownMenuItem(
                  value: category,
                  child: Text(category.label(l10n)),
                ),
            ],
            onChanged: (value) => setState(() => _category = value),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _text,
            maxLength: supportTextMaxLength,
            minLines: 3,
            maxLines: 6,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(labelText: l10n.supportTextLabel),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.reviewCancel),
        ),
        FilledButton(
          onPressed: _category == null || _text.text.trim().isEmpty
              ? null
              : () => Navigator.of(context)
                  .pop((category: _category!, text: _text.text.trim())),
          child: Text(l10n.reviewSend),
        ),
      ],
    );
  }
}
