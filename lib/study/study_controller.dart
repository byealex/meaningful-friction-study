enum StudyCondition { baseline, implicit, explicit, postCommit }

final List<StudyCondition> conditionOrder = [
  StudyCondition.baseline,
  StudyCondition.implicit,
  StudyCondition.explicit,
  StudyCondition.postCommit,
];

int currentConditionIndex = 0;

StudyCondition get currentCondition => conditionOrder[currentConditionIndex];

bool get isLastCondition => currentConditionIndex == conditionOrder.length - 1;

void nextCondition() {
  currentConditionIndex++;
}

// Latin square
final startIndex = (participantId - 1) % conditionOrder.length