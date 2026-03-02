import 'package:incremental_ai/module/supply/component/supply_amount_tuple.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/base/upgrade_model.dart';

/// Model preset for multi-purchase upgrades.
abstract class MultiUpgradeModel extends UpgradeModel {
  final List<List<SupplyValueTuple>> costs;

  /// Constructor, requires [costs] for upgrade and limits [maximumNumberOfPurchases] to length of costs.
  MultiUpgradeModel({required super.type, required this.costs}) : super(maximumNumberOfPurchases: costs.length);

  /// Fetch costs related to current [numberOfPurchases].
  @override
  List<SupplyValueTuple> fetchCurrentSupplyCosts() {
    return costs[numberOfPurchases];
  }
}
