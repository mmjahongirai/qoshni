/// Branches and opening hours as the server stores them.
library;

import 'package:qoshni/features/business_platform/domain/live_staff/live_staff.dart';

enum LiveBranchStatus {
  active('active'),
  temporarilyClosed('temporarily_closed'),
  inactive('inactive');

  const LiveBranchStatus(this.wireValue);

  final String wireValue;

  static LiveBranchStatus fromWire(Object? value) {
    for (final status in values) {
      if (status.wireValue == value) {
        return status;
      }
    }
    return LiveBranchStatus.inactive;
  }
}

/// One weekday's regular hours (1 = Monday … 7 = Sunday).
///
/// [closesAt] earlier than [opensAt] means the branch closes after midnight.
class LiveWeekdayHours {
  const LiveWeekdayHours({
    required this.weekday,
    required this.isClosed,
    this.opensAt,
    this.closesAt,
  });

  factory LiveWeekdayHours.fromJson(Map<String, dynamic> json) {
    return LiveWeekdayHours(
      weekday: (json['weekday'] as num?)?.toInt() ?? 0,
      isClosed: json['is_closed'] == true,
      opensAt: json['opens_at'] as String?,
      closesAt: json['closes_at'] as String?,
    );
  }

  final int weekday;
  final bool isClosed;

  /// `HH:mm`, null on a closed day.
  final String? opensAt;
  final String? closesAt;

  Map<String, dynamic> toJson() => {
        'weekday': weekday,
        'is_closed': isClosed,
        if (!isClosed) 'opens_at': opensAt,
        if (!isClosed) 'closes_at': closesAt,
      };

  LiveWeekdayHours copyWith({
    bool? isClosed,
    String? opensAt,
    String? closesAt,
  }) {
    return LiveWeekdayHours(
      weekday: weekday,
      isClosed: isClosed ?? this.isClosed,
      opensAt: opensAt ?? this.opensAt,
      closesAt: closesAt ?? this.closesAt,
    );
  }
}

/// A calendar day whose hours differ from the regular week.
class LiveHourException {
  const LiveHourException({
    required this.day,
    required this.isClosed,
    this.opensAt,
    this.closesAt,
    this.note,
  });

  factory LiveHourException.fromJson(Map<String, dynamic> json) {
    return LiveHourException(
      day: DateTime.parse(json['day'] as String),
      isClosed: json['is_closed'] == true,
      opensAt: json['opens_at'] as String?,
      closesAt: json['closes_at'] as String?,
      note: json['note'] as String?,
    );
  }

  final DateTime day;
  final bool isClosed;
  final String? opensAt;
  final String? closesAt;
  final String? note;

  Map<String, dynamic> toJson() => {
        'day': _isoDate(day),
        'is_closed': isClosed,
        if (!isClosed) 'opens_at': opensAt,
        if (!isClosed) 'closes_at': closesAt,
        if (note != null && note!.trim().isNotEmpty) 'note': note!.trim(),
      };
}

String _isoDate(DateTime day) {
  final m = day.month.toString().padLeft(2, '0');
  final d = day.day.toString().padLeft(2, '0');
  return '${day.year.toString().padLeft(4, '0')}-$m-$d';
}

class LiveBranch {
  const LiveBranch({
    required this.branchId,
    required this.businessId,
    required this.name,
    required this.city,
    required this.addressText,
    required this.status,
    required this.weeklyHours,
    required this.hourExceptions,
    this.landmark,
    this.phone,
    this.latitude,
    this.longitude,
    this.isOpenNow,
  });

  factory LiveBranch.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>> rows(Object? value) => value is List
        ? value.whereType<Map<String, dynamic>>().toList()
        : const [];
    return LiveBranch(
      branchId: json['branch_id'] as String,
      businessId: json['business_id'] as String,
      name: json['name'] as String? ?? '',
      city: json['city'] as String? ?? '',
      addressText: json['address_text'] as String? ?? '',
      landmark: json['landmark'] as String?,
      phone: json['phone'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      status: LiveBranchStatus.fromWire(json['status']),
      isOpenNow: json['is_open_now'] as bool?,
      weeklyHours:
          rows(json['weekly_hours']).map(LiveWeekdayHours.fromJson).toList(),
      hourExceptions:
          rows(json['hour_exceptions']).map(LiveHourException.fromJson).toList(),
    );
  }

  final String branchId;
  final String businessId;
  final String name;
  final String city;
  final String addressText;
  final String? landmark;
  final String? phone;
  final double? latitude;
  final double? longitude;
  final LiveBranchStatus status;

  /// Null until the owner sets weekly hours.
  final bool? isOpenNow;
  final List<LiveWeekdayHours> weeklyHours;
  final List<LiveHourException> hourExceptions;

  bool get hasHours => weeklyHours.length == 7;
}

/// Branch fields the owner edits (hours are saved separately).
class LiveBranchDraft {
  const LiveBranchDraft({
    required this.name,
    required this.city,
    required this.addressText,
    required this.status,
    this.landmark,
    this.phone,
    this.latitude,
    this.longitude,
  });

  final String name;
  final String city;
  final String addressText;
  final String? landmark;
  final String? phone;
  final double? latitude;
  final double? longitude;
  final LiveBranchStatus status;

  /// Blank optional fields are sent as null so an edit can clear them.
  Map<String, dynamic> toJson() {
    String? optional(String? value) {
      final trimmed = value?.trim() ?? '';
      return trimmed.isEmpty ? null : trimmed;
    }

    return {
      'name': name.trim(),
      'city': city.trim(),
      'address_text': addressText.trim(),
      'landmark': optional(landmark),
      'phone': optional(phone),
      'latitude': latitude,
      'longitude': longitude,
      'status': status.wireValue,
    };
  }
}

/// Mon–Sat 09:00–18:00, Sunday closed: the starting point for a new branch.
List<LiveWeekdayHours> defaultLiveWeek() => [
      for (var day = 1; day <= 7; day++)
        LiveWeekdayHours(
          weekday: day,
          isClosed: day == 7,
          opensAt: day == 7 ? null : '09:00',
          closesAt: day == 7 ? null : '18:00',
        ),
    ];

/// A business the signed-in person owns or works for.
class LiveBusinessSummary {
  const LiveBusinessSummary({
    required this.businessId,
    required this.applicationId,
    required this.displayName,
    required this.isActive,
    this.role = BusinessMemberRole.owner,
  });

  factory LiveBusinessSummary.fromJson(Map<String, dynamic> json) {
    return LiveBusinessSummary(
      businessId: json['business_id'] as String,
      applicationId: json['application_id'] as String,
      displayName: json['display_name'] as String? ?? '',
      isActive: json['status'] == 'active',
      role: BusinessMemberRole.fromWire(json['role']),
    );
  }

  final String businessId;
  final String applicationId;
  final String displayName;

  /// False while the business is suspended: branches are read-only.
  final bool isActive;
  final BusinessMemberRole role;
}
