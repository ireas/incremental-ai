import 'package:incremental_ai/engine/translator/translator.dart';
import 'package:incremental_ai/module/quest/model/objective/objective_model.dart';

/// Objective that requires the player to wait for a set time.
class WaitObjective extends ObjectiveModel {
  // source
  static const String _sourceId = "objective.wait";

  // targets
  final double _targetTime;
  double _currentTime = 0;

  // user interface
  late final String _rawLabel;

  /// Constructor, sets [_rawLabel] and replaces final values.
  WaitObjective(this._targetTime) {
    Map<String, String> replacements = {"target_time": _targetTime.toString()};
    _rawLabel = Translator.instance.translateAndReplace("$_sourceId.label", replacements);
  }

  /// Updates delta time on each update.
  @override
  void update(double deltaTime) {
    super.update(deltaTime);
    _currentTime += deltaTime;
  }

  /// Completes if [_targetTime] is reached.
  @override
  bool isCompleted() {
    return _currentTime >= _targetTime;
  }

  /// Never fails.
  @override
  bool isFailed() {
    return false;
  }

  /// Replaces dynamic values in [_rawLabel].
  @override
  String buildLabel() {
    Map<String, String> replacements = {"current_time": _currentTime.toString()};
    return Translator.instance.replace(_rawLabel, replacements);
  }
}
