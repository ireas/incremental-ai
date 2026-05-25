import 'package:get_it/get_it.dart';
import 'package:incremental_ai/engine/archetype/repository/repository_archetype.dart';
import 'package:incremental_ai/engine/utility/has_update.dart';
import 'package:incremental_ai/engine/utility/has_validation.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/base/upgrade_model.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/upgrade_type.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/variant/emergency_repairs_upgrade.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/variant/increase_scrap_capacity_upgrade.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/variant/meaning.dart';

/// Repository for Upgrade module.
class UpgradeRepository extends RepositoryArchetype with HasValidation, HasUpdate {
  /// Singleton instance.
  static UpgradeRepository get instance => GetIt.I<UpgradeRepository>();

  /// Flag that determines whether this module has been unlocked.
  bool _unlocked = false;

  bool get unlocked => _unlocked;

  set unlocked(bool value) {
    _unlocked = value;
    notifyListeners();
  }

  /// All models mapped by their type.
  final Map<UpgradeType, UpgradeModel> _models = {};

  @override
  Future<void> initializeModels() async {
    _models[UpgradeType.emergencyRepairs] = EmergencyRepairsUpgrade();
    _models[UpgradeType.increaseScrapCapacity] = IncreaseScrapCapacityUpgrade();
    _models[UpgradeType.meaning] = MeaningUpgrade();
  }

  @override
  void validate() {
    for (UpgradeType type in UpgradeType.values) {
      if (!_models.containsKey(type)) {
        logger.e("No model defined for $type");
      }
    }
  }

  @override
  void update(double deltaTime) {
    if (!_unlocked) {
      return;
    }
    for (UpgradeModel model in _models.values) {
      model.update();
    }
    notifyListeners();
  }

  /// Fetches the model corresponding to [type] from [_models].
  /// If no model is defined for type, throws [StateError].
  UpgradeModel fetch(UpgradeType type) {
    return _models[type] ?? (throw StateError('No model found for $type'));
  }

  /// Fetches all models in [_models] map and returns them as list.
  List<UpgradeModel> fetchAll() {
    return _models.values.toList();
  }
}
