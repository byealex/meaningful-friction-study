import 'package:app/screens/study_setup_screen.dart';
import 'package:app/study/study_controller.dart';
import 'package:flutter/material.dart';

class StudyConsentPage extends StatefulWidget {
  const StudyConsentPage({super.key});

  @override
  State<StudyConsentPage> createState() => _StudyConsentPageState();
}

class _StudyConsentPageState extends State<StudyConsentPage> {
  bool _hasConsent = false;

  void _setupStudy() {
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

    consentedAt = DateTime.now();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: ((context) => StudySetupScreen(
          participantNumber: participantNumber,
          participantId: participantId,
        )),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: .end,
              mainAxisSize: .min,
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Study information',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(fontWeight: FontWeight.normal),
                ),
                const SizedBox(height: 8),
                const Text(
                  'I\'m studying how people experience different ways of confirming a personal goal as part of my thesis at USTP. The prototype tasks take about three minutes.',
                ),
                const SizedBox(height: 24),
                Text(
                  'What you\'ll do',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(fontWeight: FontWeight.normal),
                ),
                const SizedBox(height: 8),
                const Text(
                  'You\'ll enter one personal goal and try four ways of confirming it. After each round, you\'ll answer a short questionnaire. In one round, you\'ll also write a short reflection. Choose a goal you\'re comfortable sharing, and leave names and other personal details out of your answers.',
                ),
                const SizedBox(height: 24),
                Text(
                  'What we\'ll save',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(fontWeight: FontWeight.normal),
                ),
                const SizedBox(height: 8),
                const Text(
                  'We\'ll save your goal, written reflection, questionnaire answers, and the order in which you completed the rounds. Your responses will be stored under your participant code and used for thesis analysis.',
                ),
                const SizedBox(height: 24),
                Text(
                  'Taking part is voluntary',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(fontWeight: FontWeight.normal),
                ),
                const SizedBox(height: 8),
                const Text(
                  'You can stop at any time by closing this page. '
                  'If you leave before tapping Submit on the final questionnaire, '
                  'your responses will not be saved.',
                ),
                const SizedBox(height: 16),
                const Text(
                  'If you have questions about the study or would like to request removal '
                  'of your submitted responses, email cc241018@ustp-students.at. '
                  'For a removal request, please include your participant code so I can '
                  'find your responses.',
                ),
                const SizedBox(height: 24),
                Text(
                  'Follow-up interview',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(fontWeight: FontWeight.normal),
                ),
                const SizedBox(height: 8),
                const Text(
                  'This consent covers the prototype tasks and your app responses. I\'ll ask separately about the interview and audio recording.',
                ),
                const SizedBox(height: 16),
                CheckboxListTile(
                  titleAlignment: ListTileTitleAlignment.top,
                  horizontalTitleGap: 8,
                  value: _hasConsent,
                  onChanged: (value) => setState(() {
                    _hasConsent = value ?? false;
                  }),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'I\'ve read the study information and voluntarily agree to take part in the prototype tasks and to the use of my app responses as described above.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _hasConsent ? _setupStudy : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Continue'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
