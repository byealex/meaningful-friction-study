import 'package:app/screens/goal_confirmation_screen.dart';
import 'package:app/screens/study_complete_screen.dart';
import 'package:app/study/study_controller.dart';
import 'package:flutter/material.dart';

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

  void _submitResponse() {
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
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   title: const Text('Questionnaire'),
      // ),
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
                        ? _submitResponse
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Submit response'),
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
