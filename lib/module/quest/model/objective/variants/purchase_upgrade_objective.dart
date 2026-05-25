import 'package:incremental_ai/engine/translator/translator.dart';
import 'package:incremental_ai/module/quest/model/objective/objective_model.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/upgrade_state.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/upgrade_type.dart';
import 'package:incremental_ai/module/upgrade/upgrade_repository.dart';

/// Objective that requires the player to wait for a set time.
class PurchaseUpgradeObjective extends ObjectiveModel {
  // source
  static const String _sourceId = "objective.purchase_upgrade";

  // targets
  final UpgradeType _targetUpgrade;

  // user interface
  late final String _rawLabel;

  /// Constructor, sets [_rawLabel] and replaces final values.
  PurchaseUpgradeObjective(this._targetUpgrade) {
    Map<String, String> replacements = {"upgrade": _targetUpgrade.name};
    _rawLabel = Translator.instance.translateAndReplace("$_sourceId.label", replacements);
  }

  /// Completes if [_targetTime] is reached.
  @override
  bool isCompleted() {
    return UpgradeRepository.instance.fetch(_targetUpgrade).state == UpgradeState.completelyPurchased;
  }

  /// Never fails.
  @override
  bool isFailed() {
    return false;
  }

  /// Replaces dynamic values in [_rawLabel].
  @override
  String buildLabel() {
    return _rawLabel;
  }
}
