import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/routing/route_paths.dart';

/// When a lawyer approves the texts: their date, such as `2027-01-15`.
///
/// People are asked to agree only while the server names the same date in
/// `QOSHNI_LEGAL_VERSION`. Empty while the texts are drafts.
const String legalTextVersion = '';

/// The texts in `assets/legal`, one file per language.
///
/// `tool/legal_html.dart` makes the public web pages from the same files.
enum LegalDocument {
  terms,
  privacy,

  /// For sellers; shown where they apply to open a shop.
  business;

  static const forEveryone = [terms, privacy];

  String title(AppLocalizations l10n) => switch (this) {
        terms => l10n.legalTerms,
        privacy => l10n.legalPrivacy,
        business => l10n.legalBusiness,
      };

  String asset(String language) => 'assets/legal/${name}_$language.md';
}

class LegalPage extends StatefulWidget {
  const LegalPage({required this.document, super.key});

  final LegalDocument document;

  @override
  State<LegalPage> createState() => _LegalPageState();
}

class _LegalPageState extends State<LegalPage> {
  late Future<String> _text;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final language = Localizations.localeOf(context).languageCode;
    _text = rootBundle.loadString(widget.document.asset(language));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          // The consent page opens this one outside the router.
          onPressed: () => Navigator.canPop(context)
              ? Navigator.pop(context)
              : context.go(RoutePaths.home),
        ),
        title: Text(widget.document.title(AppLocalizations.of(context))),
      ),
      body: SafeArea(
        child: FutureBuilder(
          future: _text,
          builder: (context, snapshot) => SingleChildScrollView(
            padding: responsivePagePadding(context),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: SelectionArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final line in (snapshot.data ?? '').split('\n'))
                        if (line.trim().isNotEmpty) _line(context, line.trim()),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _line(BuildContext context, String line) {
    final theme = Theme.of(context);
    final body = theme.textTheme.bodyLarge?.copyWith(height: 1.5);
    if (line.startsWith('# ')) {
      return const SizedBox.shrink(); // The app bar shows it.
    }
    if (line.startsWith('## ')) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.xs),
        child: Semantics(
          header: true,
          child: Text(line.substring(3), style: theme.textTheme.titleMedium),
        ),
      );
    }
    if (line.startsWith('> ')) {
      return Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.secondaryContainer,
          borderRadius: AppRadius.mdAll,
        ),
        child: Text(
          line.substring(2),
          style: TextStyle(color: theme.colorScheme.onSecondaryContainer),
        ),
      );
    }
    if (line.startsWith('- ')) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('•  ', style: body),
            Expanded(child: Text(line.substring(2), style: body)),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text(line, style: body),
    );
  }
}

/// Links to the documents: those for everyone unless [documents] says otherwise.
class LegalLinks extends StatelessWidget {
  const LegalLinks({
    this.documents = LegalDocument.forEveryone,
    this.onOpen,
    super.key,
  });

  final List<LegalDocument> documents;

  /// Opens a document; the router does it when null.
  final ValueChanged<LegalDocument>? onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        for (final document in documents)
          TextButton(
            onPressed: () => onOpen != null
                ? onOpen!(document)
                : context.pushNamed(
                    RouteNames.legal,
                    pathParameters: {'document': document.name},
                  ),
            child: Text(document.title(l10n)),
          ),
      ],
    );
  }
}
