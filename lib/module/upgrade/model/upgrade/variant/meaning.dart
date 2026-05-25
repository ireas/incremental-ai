import 'package:incremental_ai/module/upgrade/model/upgrade/base/single_upgrade_model.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/upgrade_type.dart';

/// This Meaning upgrade is will end the tutorial and begin the more open game.
class MeaningUpgrade extends SingleUpgradeModel {
  /// Constructor.
  MeaningUpgrade()
    : super(
        type: UpgradeType.meaning,
        costs: [],
      );

  @override
  void onPurchase() {
    // TODO: add post-tutorial feature.
  }
}
