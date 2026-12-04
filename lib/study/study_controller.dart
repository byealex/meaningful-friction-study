enum StudyCondition { baseline, implicit, explicit, postCommit }

const List<StudyCondition> conditions = [
  StudyCondition.baseline,
  StudyCondition.implicit,
  StudyCondition.explicit,
  StudyCondition.postCommit,
];

int currentConditionIndex = 0;
int _startIndex = 0;

StudyCondition get currentCondition =>
    conditions[(_startIndex + currentConditionIndex) % conditions.length];

void initializeStudy(int participantNumber) {
  _startIndex = (participantNumber - 1) % conditions.length;
  currentConditionIndex = 0;
}

bool get isLastCondition => currentConditionIndex == conditions.length - 1;

void nextCondition() {
  currentConditionIndex++;
}
