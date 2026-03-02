import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';

/// Tuple that contains a [type] and a [value].
/// Can be used to describe supply costs, rewards or other changes.
class SupplyValueTuple {
  final SupplyType type;
  final double value;

  /// Constructor.
  SupplyValueTuple({required this.type, required this.value});
}
