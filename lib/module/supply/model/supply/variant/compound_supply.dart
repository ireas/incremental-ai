import 'package:flutter/material.dart';
import 'package:incremental_ai/module/supply/model/supply/base/supply_model.dart';
import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';

/// The Compound is a more complex material resource that needs to be assembled.
class CompoundSupply extends SupplyModel {
  CompoundSupply({super.type = SupplyType.compound, super.color = const Color.fromARGB(255, 89, 26, 26)});
}
