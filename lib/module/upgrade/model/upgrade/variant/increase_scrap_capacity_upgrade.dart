import 'package:incremental_ai/module/supply/action/supply_capacity_actions.dart';
import 'package:incremental_ai/module/supply/component/supply_amount_tuple.dart';
import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/base/multi_upgrade_model.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/upgrade_type.dart';

/// Increases scap capacity.
class IncreaseScrapCapacityUpgrade extends MultiUpgradeModel {
  static const double increasePerLevel = 1.0;

  /// Constructor.
  IncreaseScrapCapacityUpgrade()
    : super(
        type: UpgradeType.increaseScrapCapacity,
        costs: [
          [SupplyValueTuple(type: SupplyType.scrap, value: 0.6)],
          [SupplyValueTuple(type: SupplyType.scrap, value: 0.6)],
          [SupplyValueTuple(type: SupplyType.scrap, value: 0.6)],
          [SupplyValueTuple(type: SupplyType.scrap, value: 0.6)],
        ],
      );

  @override
  void onPurchase() {
    SupplyCapacityActions.instance.increase(SupplyValueTuple(type: SupplyType.scrap, value: increasePerLevel));
  }
}
