import 'package:get_it/get_it.dart';
import 'package:incremental_ai/engine/archetype/action/action_archetype.dart';
import 'package:incremental_ai/module/upgrade/upgrade_repository.dart';

/// Upgrade actions that allow for meta information manipulation.
class UpgradeMetaActions extends ActionArchetype {
  /// Singleton instance.
  static UpgradeMetaActions get instance => GetIt.I<UpgradeMetaActions>();

  /// Unlocks the upgrade module.
  void unlock() {
    UpgradeRepository.instance.unlocked = true;
  }
}
