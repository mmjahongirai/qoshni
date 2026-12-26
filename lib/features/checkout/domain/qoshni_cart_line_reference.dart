/// Which item of which shop a cart line is for, by the server's own ids.
class QoshniCartLineReference {
  const QoshniCartLineReference({
    required this.businessStableId,
    required this.catalogItemStableId,
  });

  final String businessStableId;
  final String catalogItemStableId;

  @override
  bool operator ==(Object other) {
    return other is QoshniCartLineReference &&
        other.businessStableId == businessStableId &&
        other.catalogItemStableId == catalogItemStableId;
  }

  @override
  int get hashCode => Object.hash(businessStableId, catalogItemStableId);
}
