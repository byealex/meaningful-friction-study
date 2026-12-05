enum StudyCondition { baseline, implicit, explicit, postCommit }

const List<StudyCondition> conditions = [
  StudyCondition.baseline,
  StudyCondition.implicit,
  StudyCondition.explicit,
  StudyCondition.postCommit,
];

int currentConditionIndex = 0;
int _startIndex = 0;
String studyParticipantId = '';
DateTime? consentedAt;
String explicitReflection = '';

final completedRounds = <int, Map<String, Object>>{};

StudyCondition get currentCondition =>
    conditions[(_startIndex + currentConditionIndex) % conditions.length];

void initializeStudy({
  required int participantNumber,
  required String participantId,
}) {
  _startIndex = (participantNumber - 1) % conditions.length;
  studyParticipantId = participantId;
  currentConditionIndex = 0;
  explicitReflection = '';
  completedRounds.clear();
}

bool get isLastCondition => currentConditionIndex == conditions.length - 1;

void nextCondition() {
  currentConditionIndex++;
}
