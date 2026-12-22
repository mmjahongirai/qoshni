import 'package:flutter/foundation.dart';
import 'package:qoshni/features/checkout/domain/qoshni_branch_availability.dart';

/// The branch chosen for the order being prepared.
class QoshniCheckoutBranchController extends ChangeNotifier {
  QoshniCheckoutBranchController({required this.fetch});

  final Future<QoshniBranchAvailability?> Function(String businessStableId)
      fetch;

  QoshniBranchAvailability? _availability;
  String? _businessStableId;
  String? _selectedId;
  int _request = 0;
  bool _loading = false;

  /// Null until the server has answered.
  QoshniBranchAvailability? get availability => _availability;
  bool get loading => _loading;

  QoshniBranchOption? get selected {
    for (final branch in _availability?.branches ?? const []) {
      if (branch.branchId == _selectedId) {
        return branch;
      }
    }
    return null;
  }

  bool get needsChoice =>
      (_availability?.branches.length ?? 0) > 1 && selected == null;

  /// False only when the server would refuse the order for sure. When the
  /// branches could not be read, the server decides at placement.
  bool get canOrder {
    final known = _availability;
    if (known == null) {
      return !_loading;
    }
    if (!known.acceptsOrders) {
      return false;
    }
    return known.branches.isEmpty || (selected?.acceptsOrders ?? false);
  }

  /// Orders come from one business; a mixed cart has no branch to choose.
  Future<void> load(Iterable<String> businessStableIds) async {
    final ids = businessStableIds.toSet();
    final request = ++_request;
    final business = ids.length == 1 ? ids.first : null;
    if (business != _businessStableId) {
      _businessStableId = business;
      _availability = null;
      _selectedId = null;
    }
    if (business == null) {
      _loading = false;
      notifyListeners();
      return;
    }
    _loading = true;
    notifyListeners();
    final result = await fetch(business);
    if (request != _request) {
      return;
    }
    _loading = false;
    _availability = result;
    final branches = result?.branches ?? const <QoshniBranchOption>[];
    if (branches.length == 1) {
      _selectedId = branches.first.branchId;
    }
    notifyListeners();
  }

  void select(String branchId) {
    if (_selectedId == branchId) {
      return;
    }
    _selectedId = branchId;
    notifyListeners();
  }
}
