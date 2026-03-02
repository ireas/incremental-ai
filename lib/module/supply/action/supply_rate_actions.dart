import 'package:get_it/get_it.dart';
import 'package:incremental_ai/engine/archetype/action/action_archetype.dart';
import 'package:incremental_ai/module/supply/component/supply_amount_tuple.dart';
import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';
import 'package:incremental_ai/module/supply/supply_repository.dart';

/// Actions regarding supply rates.
class SupplyRateActions extends ActionArchetype {
  /// Singleton instance.
  static SupplyRateActions get instance => GetIt.I<SupplyRateActions>();

  /// Fetches current rate, targets model with set [type].
  double inspect(SupplyType type) {
    return SupplyRepository.instance.fetch(type).rate;
  }

  /// Adds rate of [tuple] to supply defined by type in [tuple].
  void add(SupplyValueTuple tuple) {
    SupplyRepository.instance.fetch(tuple.type).rate += tuple.value;
  }

  /// Subtracts rate of [tuple] to supply defined by type in [tuple].
  void subtract(SupplyValueTuple tuple) {
    SupplyRepository.instance.fetch(tuple.type).rate -= tuple.value;
  }
}
