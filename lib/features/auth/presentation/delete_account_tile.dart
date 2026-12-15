import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/features/auth/data/account_deletion_repository.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';

/// Profile row that deletes the signed-in account after a clear warning.
///
/// Required by the App Store and Google Play for apps with sign-up.
class DeleteAccountTile extends StatelessWidget {
  const DeleteAccountTile({required this.authController, super.key});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Icon(Icons.delete_forever_outlined, color: scheme.error),
      title: Text(
        l10n.accountDeleteTitle,
        style: TextStyle(color: scheme.error),
      ),
      subtitle: Text(l10n.accountDeleteSubtitle),
      onTap: authController.busy ? null : () => _confirm(context),
    );
  }

  Future<void> _confirm(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.accountDeleteConfirmTitle),
        content: Text(l10n.accountDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.accountDeleteCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.accountDeleteConfirmAction),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    String message;
    try {
      await authController.deleteAccount();
      message = l10n.accountDeleteDone;
    } on AccountDeletionFailure catch (failure) {
      message = switch (failure.error) {
        AccountDeletionError.ownsBusiness => l10n.accountDeleteOwnsBusiness,
        AccountDeletionError.walletNotEmpty => l10n.accountDeleteWalletNotEmpty,
        _ => l10n.accountDeleteFailed,
      };
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}
