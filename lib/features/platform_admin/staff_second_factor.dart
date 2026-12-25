import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/platform_admin/staff_api.dart';

/// Asks staff for the code of their authenticator app; connects it first if new.
class StaffSecondFactor extends StatefulWidget {
  const StaffSecondFactor({
    required this.api,
    required this.connected,
    required this.onVerified,
    super.key,
  });

  final StaffApi api;
  final bool connected;
  final VoidCallback onVerified;

  @override
  State<StaffSecondFactor> createState() => _StaffSecondFactorState();
}

class _StaffSecondFactorState extends State<StaffSecondFactor> {
  final _code = TextEditingController();
  String? _key;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    String? error;
    try {
      await action();
    } on ApiFailure catch (failure) {
      error = switch (failure.statusCode) {
        400 => l10n.staffCodeWrong,
        429 => l10n.staffCodeLocked,
        _ => l10n.staffLoadFailed,
      };
    }
    if (mounted) {
      setState(() {
        _busy = false;
        _error = error;
      });
    }
  }

  Future<void> _start() => _run(() async {
        final key = await widget.api.setUpSecondFactor();
        if (mounted) {
          setState(() => _key = key);
        }
      });

  Future<void> _confirm() => _run(() async {
        final code = _code.text;
        _code.clear();
        await widget.api.verifySecondFactor(code);
        if (mounted) {
          widget.onVerified();
        }
      });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final key = _key;
    final askCode = widget.connected || key != null;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Text(
                l10n.staffCodeTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                widget.connected
                    ? l10n.staffCodeHint
                    : key == null
                        ? l10n.staffCodeConnectHint
                        : l10n.staffCodeKeyHint,
              ),
              if (key != null) ...[
                SelectableText(
                  // Groups of four are easier to type.
                  key.replaceAllMapped(
                    RegExp('.{4}(?=.)'),
                    (match) => '${match[0]} ',
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                OutlinedButton(
                  onPressed: () => Clipboard.setData(ClipboardData(text: key)),
                  child: Text(l10n.staffCodeCopyKey),
                ),
              ],
              if (askCode)
                TextField(
                  controller: _code,
                  autofocus: widget.connected,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  maxLength: 6,
                  decoration: InputDecoration(labelText: l10n.staffCodeField),
                ),
              if (_error case final error?)
                Text(
                  error,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ListenableBuilder(
                listenable: _code,
                builder: (context, _) => FilledButton(
                  onPressed: _busy || (askCode && _code.text.length != 6)
                      ? null
                      : askCode
                          ? _confirm
                          : _start,
                  child: Text(
                    askCode ? l10n.staffConfirmCode : l10n.staffCodeConnect,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
