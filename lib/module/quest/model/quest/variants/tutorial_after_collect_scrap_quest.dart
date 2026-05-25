import 'package:incremental_ai/module/quest/model/objective/variants/collect_supply_objective.dart';
import 'package:incremental_ai/module/quest/model/quest/base/quest_model.dart';
import 'package:incremental_ai/module/quest/model/quest/quest_type.dart';
import 'package:incremental_ai/module/quest/quest_repository.dart';
import 'package:incremental_ai/module/routine/action/routine_state_actions.dart';
import 'package:incremental_ai/module/routine/model/routine/routine_type.dart';
import 'package:incremental_ai/module/supply/action/supply_state_actions.dart';
import 'package:incremental_ai/module/supply/model/supply/supply_type.dart';

/// Tutorial quest that is called after first one.
class TutorialCollectScrapAfterQuest extends QuestModel {
  /// Constructor.
  TutorialCollectScrapAfterQuest()
    : super(
        type: QuestType.tutorialTwo,
        objectives: {CollectSupplyObjective(SupplyType.scrap, 2), CollectSupplyObjective(SupplyType.compound, 2)},
      );

  /// No requirements needed on activation.
  @override
  void onActivation() {
    SupplyStateActions.instance.unlock(SupplyType.compound);
    RoutineStateActions.instance.unlock(RoutineType.refineScrap);
  }

  @override
  void onCompletion() {
    QuestRepository.instance.fetch(QuestType.tutorialFindMeaning).activate();
  }

  /// Never fails.
  @override
  void onFail() {}
}
