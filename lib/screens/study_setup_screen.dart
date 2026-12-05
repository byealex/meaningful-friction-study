import 'package:app/screens/goal_confirmation_screen.dart';
import 'package:app/study/study_controller.dart';
import 'package:flutter/material.dart';

class StudySetupScreen extends StatefulWidget {
  const StudySetupScreen({super.key});

  @override
  State<StudySetupScreen> createState() => _StudySetupScreenState();
}

class _StudySetupScreenState extends State<StudySetupScreen> {
  String _goal = '';

  void _startStudy() {
    final participantId = Uri.base.queryParameters['participant'];
    final match = RegExp(r'^P([0-9]+)$').firstMatch(participantId ?? '');
    final participantNumber = int.tryParse(match?.group(1) ?? '');
    if (participantId == null ||
        participantNumber == null ||
        participantNumber < 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Open the study using your participant link.'),
        ),
      );
      return;
    }

    initializeStudy(
      participantNumber: participantNumber,
      participantId: participantId,
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            GoalConfirmationScreen(goal: _goal, condition: currentCondition),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: .start,
            mainAxisAlignment: .end,
            children: [
              Text(
                'Set a personal goal',
                style: Theme.of(context).textTheme.headlineLarge!
                    .copyWith(fontWeight: FontWeight.normal),
              ),
              // const SizedBox(height: 16),
              // const Text(
              //   'You will experience four different ways of confirming a personal goal. After each interaction, you will answer a few short questions.',
              // ),
              // const SizedBox(height: 16),
              Spacer(),
              const Text('Think of a goal you would like to achieve.'),
              const SizedBox(height: 16),
              TextField(
                minLines: 2,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  hintText: 'Enter your goal here...',
                ),
                onChanged: (value) {
                  setState(() {
                    _goal = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _goal.isEmpty ? null : _startStudy,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Start study'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
