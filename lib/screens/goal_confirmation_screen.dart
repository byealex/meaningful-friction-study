import 'package:app/screens/questionnaire_screen.dart';
import 'package:app/screens/success_screen.dart';
import 'package:app/study/study_controller.dart';
import 'package:app/widgets/conditions/baseline_confirmation.dart';
import 'package:app/widgets/conditions/explicit_confirmation.dart';
import 'package:app/widgets/conditions/implicit_confirmation.dart';
import 'package:app/widgets/conditions/post_commit_confirmation.dart';
import 'package:flutter/material.dart';

class GoalConfirmationScreen extends StatefulWidget {
  const GoalConfirmationScreen({
    super.key,
    required this.goal,
    required this.condition,
  });

  final String goal;
  final StudyCondition condition;

  @override
  State<GoalConfirmationScreen> createState() => _GoalConfirmationScreenState();
}

class _GoalConfirmationScreenState extends State<GoalConfirmationScreen> {
  bool _isConfirmed = false;

  Widget _buildConfirmationBody() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Text(
            'Confirm your goal',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 20),
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: 100,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: const Color.fromARGB(255, 230, 230, 230),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              widget.goal,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const Spacer(),
          _buildConditionBody(),
        ],
      ),
    );
  }

  Widget _buildConditionBody() {
    switch (widget.condition) {
      case StudyCondition.baseline:
        return BaselineConfirmation(onConfirm: _confirmGoal);
      case StudyCondition.implicit:
        return ImplicitConfirmation(onConfirm: _confirmGoal);
      case StudyCondition.explicit:
        return ExplicitConfirmation(onConfirm: _confirmGoal);
      case StudyCondition.postCommit:
        return PostCommitConfirmation(onConfirm: _confirmGoal);
    }
  }

  void _confirmGoal() {
    setState(() {
      _isConfirmed = true;
    });
  }

  void _continueToQuestionnaire() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => QuestionnaireScreen(goal: widget.goal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(widget.condition.name),
      //   automaticallyImplyLeading: false,
      // ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: _isConfirmed
              ? SuccessScreen(
                  goal: widget.goal,
                  condition: widget.condition,
                  onContinue: _continueToQuestionnaire,
                )
              : _buildConfirmationBody(),
        ),
      ),
    );
  }
}
