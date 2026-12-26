import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';

String formatUzsGrouped(int amountUzs, String localeName) {
  return NumberFormat.decimalPattern(localeName).format(amountUzs);
}

/// "8 000 so‘m" in the reader's language.
String formatSom(AppLocalizations l10n, int amount) =>
    l10n.tradeRulesAmount(formatUzsGrouped(amount, l10n.localeName));
