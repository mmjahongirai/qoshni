import 'package:qoshni/core/network/json_api.dart';
import 'package:qoshni/features/reviews/domain/shop_review.dart';
import 'package:qoshni/features/support/support_ticket.dart';

/// Most rows one staff list shows.
const staffListLimit = 50;

enum StaffRole {
  onboardingReviewer('business_onboarding_reviewer'),
  moderator('moderator'),
  support('support');

  const StaffRole(this.wireValue);

  final String wireValue;
}

DateTime _time(Object? value) => DateTime.parse(value! as String).toLocal();

/// A business asking to be verified.
class KycApplication {
  KycApplication.fromJson(Map<String, dynamic> json)
      : id = json['application_id'] as String,
        title = (json['trade_display_name'] ?? json['legal_business_name'])
            as String?,
        legalName = json['legal_business_name'] as String?,
        registrationId = json['registration_identifier'] as String?,
        taxId = json['tax_identifier'] as String?,
        email = json['business_contact_email'] as String?,
        status = json['verification_status'] as String;

  final String id;
  final String? title;
  final String? legalName;
  final String? registrationId;
  final String? taxId;
  final String? email;
  final String status;
}

/// What a reviewer may do with an application next.
enum KycAction {
  beginReview('begin-review', from: 'submitted'),
  verify('verify', from: 'under_review'),
  reject('reject', from: 'under_review'),
  suspend('suspend', from: 'verified'),
  reinstate('reinstate', from: 'suspended');

  const KycAction(this.path, {required this.from});

  final String path;
  final String from;
}

enum KycRejection {
  incomplete('incomplete_information'),
  mismatch('registration_mismatch'),
  jurisdiction('jurisdiction_unsupported'),
  policy('policy_violation'),
  other('other');

  const KycRejection(this.wireValue);

  final String wireValue;
}

class StaffReport {
  StaffReport.fromJson(Map<String, dynamic> json)
      : id = json['report_id'] as String,
        reason = ReportReason.values.firstWhere(
          (reason) => reason.wireValue == json['reason_code'],
          orElse: () => ReportReason.other,
        ),
        text = json['text'] as String?,
        createdAt = _time(json['created_at']),
        businessTitle = json['business_title'] as String?,
        review = json['review'] == null
            ? null
            : ShopReview.fromJson(json['review'] as Map<String, dynamic>);

  final String id;
  final ReportReason reason;
  final String? text;
  final DateTime createdAt;
  final String? businessTitle;

  /// Null when the report is about the shop itself.
  final ShopReview? review;
}

class AuditEvent {
  AuditEvent.fromJson(Map<String, dynamic> json)
      : id = json['event_id'] as String,
        actorId = json['actor_user_id'] as String,
        action = json['action'] as String,
        targetId = json['target_id'] as String,
        reason = json['reason_code'] as String,
        note = json['note'] as String?,
        createdAt = _time(json['created_at']);

  final String id;
  final String actorId;
  final String action;
  final String targetId;
  final String reason;
  final String? note;
  final DateTime createdAt;
}

class StaffBusiness {
  StaffBusiness.fromJson(Map<String, dynamic> json)
      : applicationId = json['application_id'] as String,
        title = json['title'] as String?,
        status = json['verification_status'] as String;

  final String applicationId;
  final String? title;
  final String status;
}

class StaffUser {
  StaffUser.fromJson(Map<String, dynamic> json)
      : userId = json['user_id'] as String,
        phone = json['phone'] as String,
        name = json['display_name'] as String?,
        status = json['status'] as String,
        orderCount = (json['order_count'] as num).toInt(),
        businesses = jsonList(json, 'businesses', StaffBusiness.fromJson);

  final String userId;
  final String phone;
  final String? name;
  final String status;
  final int orderCount;
  final List<StaffBusiness> businesses;
}

class StaffOrder {
  StaffOrder.fromJson(Map<String, dynamic> json)
      : id = json['order_id'] as String,
        businessTitle = json['business_title'] as String?,
        state = [
          json['status'],
          json['fulfillment_status'],
          json['payment_method'],
          json['payment_status'],
        ].join(' · '),
        totalMinor = (json['total_minor'] as num).toInt(),
        createdAt = _time(json['created_at']),
        lines = jsonList(
          json,
          'lines',
          (line) => '${line['title']} × ${line['quantity']}',
        );

  final String id;
  final String? businessTitle;

  /// Server words, as staff see them in the records.
  final String state;
  final int totalMinor;
  final DateTime createdAt;
  final List<String> lines;
}

/// Staff calls. The server checks the role on each one.
/// Where this sign-in stands with the authenticator app.
typedef SecondFactorStatus = ({bool required, bool connected, bool verified});

class StaffApi {
  StaffApi(this._api);

  final JsonApi _api;

  static const _page = {'limit': staffListLimit};

  Future<Set<StaffRole>> myRoles() => _api.send(
        'GET',
        'me/platform-roles',
        (data) {
          final roles = data['roles'] as List;
          return {
            for (final role in StaffRole.values)
              if (roles.contains(role.wireValue)) role,
          };
        },
      );

  Future<SecondFactorStatus> secondFactor() => _api.send(
        'GET',
        'me/second-factor',
        (data) => (
          required: data['required'] as bool,
          connected: data['connected'] as bool,
          verified: data['verified'] as bool,
        ),
      );

  /// The key to type into the authenticator app.
  Future<String> setUpSecondFactor() => _api.send(
        'POST',
        'me/second-factor/setup',
        (data) => data['key'] as String,
      );

  Future<void> verifySecondFactor(String code) => _api.send<void>(
        'POST',
        'me/second-factor/verify',
        (_) {},
        body: {'code': code},
      );

  Future<List<KycApplication>> applications() => _api.send(
        'GET',
        'internal/business/onboarding/applications',
        (data) => jsonList(data, 'applications', KycApplication.fromJson),
      );

  Future<void> decideApplication(
    String applicationId,
    KycAction action, {
    KycRejection? rejection,
  }) =>
      _api.send<void>(
        'POST',
        'internal/business/onboarding/applications/$applicationId/${action.path}',
        (_) {},
        body: {
          if (rejection != null) 'rejection_reason_code': rejection.wireValue,
        },
      );

  Future<List<StaffReport>> openReports() => _api.send(
        'GET',
        'internal/reports',
        (data) => jsonList(data, 'reports', StaffReport.fromJson),
        query: _page,
      );

  /// Also settles the open reports about the review.
  Future<void> hideReview(String reviewId, ReportReason reason, String? note) =>
      _api.send<void>(
        'POST',
        'internal/reviews/$reviewId/hide',
        (_) {},
        body: {'reason_code': reason.wireValue, 'note': note},
      );

  Future<void> decideReport(
    String reportId,
    ReportReason reason,
    String? note, {
    required bool justified,
  }) =>
      _api.send<void>(
        'POST',
        'internal/reports/$reportId/decision',
        (_) {},
        body: {
          'status': justified ? 'resolved' : 'dismissed',
          'reason_code': reason.wireValue,
          'note': note,
        },
      );

  Future<List<AuditEvent>> auditEvents() => _api.send(
        'GET',
        'internal/audit-events',
        (data) => jsonList(data, 'events', AuditEvent.fromJson),
        query: _page,
      );

  Future<List<SupportTicket>> openTickets() => _api.send(
        'GET',
        'internal/support/tickets',
        (data) => jsonList(data, 'tickets', SupportTicket.fromJson),
        query: _page,
      );

  Future<void> answerTicket(String ticketId, String text) => _api.send<void>(
        'POST',
        'internal/support/tickets/$ticketId/answer',
        (_) {},
        body: {'text': text},
      );

  /// Null when nobody has this number. The server records each look.
  Future<StaffUser?> findUser(String phone) async {
    try {
      return await _api.send(
        'POST',
        'internal/users/search',
        StaffUser.fromJson,
        body: {'phone': phone, 'reason_code': 'support_request'},
      );
    } on ApiFailure catch (error) {
      if (error.statusCode == 404) {
        return null;
      }
      rethrow;
    }
  }

  Future<List<StaffBusiness>> findBusinesses(String name) => _api.send(
        'GET',
        'internal/businesses',
        (data) => jsonList(data, 'businesses', StaffBusiness.fromJson),
        query: {'name': name, ..._page},
      );

  /// Newest first.
  Future<List<StaffOrder>> orders({
    String? buyerId,
    String? applicationId,
    String? orderId,
  }) =>
      _api.send(
        'GET',
        'internal/orders',
        (data) => jsonList(data, 'orders', StaffOrder.fromJson),
        query: {
          'buyer_user_id': ?buyerId,
          'application_id': ?applicationId,
          'order_id': ?orderId,
          ..._page,
        },
      );
}
