import 'package:incremental_ai/module/supply/component/supply_amount_tuple.dart';
import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/base/single_upgrade_model.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/upgrade_type.dart';

/// This Emergency Repair upgrade is the first goal the player has to reach to finish the timed introduction scene.
class EmergencyRepairsUpgrade extends SingleUpgradeModel {
  /// Constructor.
  EmergencyRepairsUpgrade()
    : super(
        type: UpgradeType.emergencyRepairs,
        costs: [SupplyValueTuple(type: SupplyType.scrap, value: 3)],
      );

  @override
  void onPurchase() {
    // TODO: add post-tutorial feature.
  }
}
