import 'package:app/screens/study_setup_screen.dart';
import 'package:flutter/material.dart';

class StudyConsentPage extends StatefulWidget {
  const StudyConsentPage({super.key});

  @override
  State<StudyConsentPage> createState() => _StudyConsentPageState();
}

class _StudyConsentPageState extends State<StudyConsentPage> {
  bool _hasConsent = false;

  void _setupStudy() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: ((context) => StudySetupScreen())),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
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
                      'I\'m studying how people experience different ways of confirming a personal goal as part of my thesis at USTP. The study takes about [X minutes].',
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'What you\'ll do',
                      style: Theme.of(context).textTheme.titleMedium!
                          .copyWith(fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'You\'ll enter one personal goal and try four ways of confirming it. After each round, you\'ll answer a short questionnaire. In one round, you\'ll also write a short reflection. Choose a goal you\'re comfortable sharing with the research team, and leave names and other identifying details out of your answers.',
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'What we\'ll save',
                      style: Theme.of(context).textTheme.titleMedium!
                          .copyWith(fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'We\'ll save your goal, written reflection, questionnaire answers, and the order in which you completed the rounds. Your responses will be stored under your participant code and used for thesis analysis. [Explain who can access the responses, where they\'re stored, how long they\'re kept, and whether excerpts may appear in the thesis.]',
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Taking part is voluntary',
                      style: Theme.of(context).textTheme.titleMedium!
                          .copyWith(fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'You can stop at any time by closing the study. Responses you\'ve already submitted may have been saved. To ask about removing your responses, email [university email] with your participant code. [Explain how withdrawal works and any limits that apply.]',
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'If you have questions you may ask them at any time.',
                    ),
                  ],
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.only(top: 32),
                  child: Column(
                    mainAxisAlignment: .end,
                    children: [
                      CheckboxListTile(
                        titleAlignment: ListTileTitleAlignment.top,
                        value: _hasConsent,
                        onChanged: (value) => setState(() {
                          _hasConsent = value ?? false;
                        }),
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'I\'ve read the study information and voluntarily agree to take part. I agree to the collection and use of my responses as described above.',
                        ),
                      ),
                      const SizedBox(height: 32),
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
            ],
          ),
        ),
      ),
    );
  }
}
