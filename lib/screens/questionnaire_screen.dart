import 'dart:convert';

import 'package:app/screens/goal_confirmation_screen.dart';
import 'package:app/screens/study_complete_screen.dart';
import 'package:app/study/study_controller.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

List<String> questions = [
  'The interaction felt meaningful.',
  'The decision felt like my own.',
  'I paid attention to what I was committing to.',
  'The interaction was easy to use.',
  'The interaction felt annoying or frustrating.',
  'The interaction felt like a natural part of setting a goal.',
];

class QuestionnaireScreen extends StatefulWidget {
  const QuestionnaireScreen({super.key, required this.goal});

  final String goal;

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  final Map<String, int> answers = {};
  final currentRound = currentConditionIndex + 1;
  bool _isSaving = false;

  // Store the first 3 rounds to advance immediately and round 4 sends one request with a `rounds` list containing all 4 entries in order
  void _submitResponses() async {
    final saveRound = {
      'round': currentRound,
      'condition': currentCondition.name,
      'answers': [for (var i = 1; i <= answers.length; i++) answers['Q$i']],
    };

    completedRounds[currentRound] = saveRound;

    if (!isLastCondition) {
      _advanceStudy();
      return;
    }

    final payload = {
      'participant_id': studyParticipantId,
      'rounds': [
        for (var i = 1; i <= completedRounds.length; i++) completedRounds[i],
      ],
      'goal': widget.goal,
      'reflection': explicitReflection,
      'consented_at': consentedAt!.toUtc().toIso8601String(),
    };

    setState(() {
      _isSaving = true;
    });

    try {
      final response = await http.post(
        Uri.parse(
          'https://script.google.com/macros/s/AKfycbyuD5w59aqrwuT5yn3-5S2k-aHyePRHjH_bHcEdBL0yI6JpLNgTsuScb0krsVXg8OSIaA/exec',
        ),
        headers: {'Content-Type': 'text/plain; charset=utf-8'},
        body: jsonEncode(payload),
      );

      if (response.statusCode != 200) {
        throw StateError('Save request failed');
      }

      final result = jsonDecode(response.body);
      if (result['ok'] != true) {
        throw StateError('Responses were not saved');
      }

      if (mounted) {
        _advanceStudy();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not save responses. Please try again.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _advanceStudy() {
    debugPrint('Condition: ${currentCondition.name}');
    debugPrint('Submitted answers: $answers');

    if (isLastCondition) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: ((context) => StudyCompleteScreen())),
      );
      return;
    }

    nextCondition();

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => GoalConfirmationScreen(
          goal: widget.goal,
          condition: currentCondition,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Your experience',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                buildQuestionnaireList(),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: answers.length == questions.length
                        ? _isSaving
                              ? null
                              : _submitResponses
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      _isSaving ? 'Saving responses...' : 'Submit response',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildQuestionnaireItem(int questionIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${questionIndex + 1}. ${questions[questionIndex]}',
          style: Theme.of(context).textTheme.bodyLarge!
              .copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget buildLikertScale(int questionIndex) {
    final questionKey = 'Q${questionIndex + 1}';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(5, (index) {
        final value = index + 1;
        final isSelected = answers[questionKey] == value;

        return GestureDetector(
          onTap: () {
            setState(() {
              answers[questionKey] = value;
            });
          },
          child: Container(
            width: 60,
            height: 40,
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color.fromARGB(255, 185, 185, 185)),
            ),
            child: Center(
              child: Text(
                '$value',
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(color: isSelected ? Colors.white : Colors.black),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget buildQuestionnaireList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(questions.length, (index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (index != 0) const SizedBox(height: 32),
            buildQuestionnaireItem(index),
            const SizedBox(height: 8),
            buildLikertScale(index),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Strongly disagree',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  'Strongly agree',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
