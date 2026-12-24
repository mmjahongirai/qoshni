/// Where an order goes and which branch sends it. The server prices delivery
/// from both.
class QoshniDeliveryTarget {
  const QoshniDeliveryTarget({this.savedPlaceId, this.branchId});

  final String? savedPlaceId;
  final String? branchId;

  Map<String, dynamic> toJson() => {
        if (savedPlaceId != null) 'saved_place_id': savedPlaceId,
        if (branchId != null) 'branch_id': branchId,
      };
}
