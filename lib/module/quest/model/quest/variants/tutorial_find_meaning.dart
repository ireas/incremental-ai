import 'package:incremental_ai/module/quest/model/objective/variants/purchase_upgrade_objective.dart';
import 'package:incremental_ai/module/quest/model/objective/variants/wait_objective.dart';
import 'package:incremental_ai/module/quest/model/quest/base/quest_model.dart';
import 'package:incremental_ai/module/quest/model/quest/quest_type.dart';
import 'package:incremental_ai/module/routine/action/routine_state_actions.dart';
import 'package:incremental_ai/module/routine/model/routine/routine_type.dart';
import 'package:incremental_ai/module/upgrade/action/upgrade_state_actions.dart';
import 'package:incremental_ai/module/upgrade/model/upgrade/upgrade_type.dart';
import 'package:logger/logger.dart';

/// Final tutorial quest that opens up the rest of the game.
class TutorialFindMeaning extends QuestModel {
  /// Constructor.
  TutorialFindMeaning()
    : super(
        type: QuestType.tutorialFindMeaning,
        objectives: {WaitObjective(10), PurchaseUpgradeObjective(UpgradeType.meaning)},
      );

  /// No requirements needed on activation.
  @override
  void onActivation() {
    RoutineStateActions.instance.unlock(RoutineType.refineScrap);

    Future.delayed(Duration(seconds: 10), () {
      () => UpgradeStateActions.instance.unlock(UpgradeType.meaning);
    });
  }

  /// Informs developer on completion.
  @override
  void onCompletion() {
    Logger().i("COMPLETED AGAIN WOW!!!");
  }

  /// Never fails.
  @override
  void onFail() {}
}
