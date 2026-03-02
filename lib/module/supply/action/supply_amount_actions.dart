import 'package:get_it/get_it.dart';
import 'package:incremental_ai/engine/archetype/action/action_archetype.dart';
import 'package:incremental_ai/module/supply/component/supply_amount_tuple.dart';
import 'package:incremental_ai/module/supply/model/supply/base/supply_model.dart';
import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';
import 'package:incremental_ai/module/supply/supply_repository.dart';

/// Actions regarding supply amounts.
class SupplyAmountActions extends ActionArchetype {
  /// Singleton instance.
  static SupplyAmountActions get instance => GetIt.I<SupplyAmountActions>();

  /// Fetches current value, targets model with set [type].
  double inspect(SupplyType type) {
    return SupplyRepository.instance.fetch(type).amount;
  }

  /// Checks whether the the player has sufficient supply.
  /// Target supply to check and minimum amount are part of input [tuple].
  bool hasSufficient(SupplyValueTuple tuple) {
    return SupplyRepository.instance.fetch(tuple.type).amount >= tuple.value;
  }

  /// Adds amount of [tuple] to supply defined by type in [tuple].
  void add(SupplyValueTuple tuple) {
    SupplyRepository.instance.fetch(tuple.type).amount += tuple.value;
  }

  /// Subtracts amount of [tuple] to supply defined by type in [tuple].
  void subtract(SupplyValueTuple tuple) {
    SupplyRepository.instance.fetch(tuple.type).amount -= tuple.value;
  }

  /// Returns true if target supply [type] is full.
  bool isFull(SupplyType type) {
    SupplyModel supply = SupplyRepository.instance.fetch(type);
    return supply.amount == supply.capacity;
  }
}
