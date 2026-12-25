import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/network/json_api.dart';

/// Longest question or answer the server accepts.
const supportTextMaxLength = 2000;

enum SupportCategory {
  order('order'),
  payment('payment'),
  delivery('delivery'),
  business('business'),
  account('account'),
  other('other');

  const SupportCategory(this.wireValue);

  final String wireValue;

  static SupportCategory fromWire(Object? value) => values.firstWhere(
        (category) => category.wireValue == value,
        orElse: () => other,
      );

  String label(AppLocalizations l10n) => switch (this) {
        order => l10n.supportCategoryOrder,
        payment => l10n.supportCategoryPayment,
        delivery => l10n.supportCategoryDelivery,
        business => l10n.supportCategoryBusiness,
        account => l10n.supportCategoryAccount,
        other => l10n.supportCategoryOther,
      };
}

/// One question and its answer.
class SupportTicket {
  const SupportTicket({
    required this.ticketId,
    required this.category,
    required this.text,
    required this.createdAt,
    this.orderId,
    this.answerText,
    this.userId,
  });

  factory SupportTicket.fromJson(Map<String, dynamic> json) => SupportTicket(
        ticketId: json['ticket_id'] as String,
        category: SupportCategory.fromWire(json['category']),
        text: json['text'] as String,
        createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
        orderId: json['order_id'] as String?,
        answerText: json['answer_text'] as String?,
        userId: json['user_id'] as String?,
      );

  final String ticketId;
  final SupportCategory category;
  final String text;
  final DateTime createdAt;
  final String? orderId;

  /// Null while nobody answered.
  final String? answerText;

  /// Who asked; sent only to support staff.
  final String? userId;
}

class SupportRepository {
  SupportRepository(this._api);

  final JsonApi _api;

  bool get isSignedIn => (_api.accessToken() ?? '').isNotEmpty;

  /// Newest first.
  Future<List<SupportTicket>> myTickets() => _api.send(
        'GET',
        'support/tickets',
        (data) => jsonList(data, 'tickets', SupportTicket.fromJson),
        query: {'limit': 50},
      );

  Future<void> ask({
    required SupportCategory category,
    required String text,
    String? orderId,
  }) =>
      _api.send<void>(
        'POST',
        'support/tickets',
        (_) {},
        body: {
          'category': category.wireValue,
          'text': text,
          'order_id': orderId,
        },
      );
}
