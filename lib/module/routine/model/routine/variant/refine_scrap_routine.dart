import 'package:incremental_ai/module/routine/model/routine/base/routine_model.dart';
import 'package:incremental_ai/module/routine/model/routine/routine_type.dart';
import 'package:incremental_ai/module/supply/action/supply_amount_actions.dart';
import 'package:incremental_ai/module/supply/component/supply_amount_tuple.dart';
import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';

/// Refinement routine to convert scrap into compound material.
/// - if not sufficient scrap is available, the conversion will take as much as there is currently there.
/// - the conversion stops if compound material is full already
class RefineScrapRoutine extends RoutineModel {
  /// Conversion rate from scrap to compound.
  static const double conversionRate = 0.05;

  /// Base amount of scrap that gets refined each second.
  static const double baseInput = 0.1;

  /// Current maximum refinement input, depends on [level].
  double maximumInput = 0;

  /// Constructor.
  RefineScrapRoutine({super.type = RoutineType.refineScrap, super.processingCost = 1});

  @override
  void onLevelChange() {
    maximumInput = level * baseInput;
  }

  @override
  void update(double deltaTime) {
    // if compound is full, skip refinement
    if (SupplyAmountActions.instance.isFull(SupplyType.compound)) {
      return;
    }

    // determine how much scrap can be refined
    double scrapInput = SupplyAmountActions.instance.inspect(SupplyType.scrap).clamp(0, maximumInput * deltaTime);
    double compoundOutput = scrapInput * conversionRate;

    // remove raw scrap and add refined compound
    SupplyAmountActions.instance.subtract(SupplyValueTuple(type: SupplyType.scrap, value: scrapInput));
    SupplyAmountActions.instance.add(SupplyValueTuple(type: SupplyType.compound, value: compoundOutput));
  }
}
