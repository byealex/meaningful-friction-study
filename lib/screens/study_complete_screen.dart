import 'package:flutter/material.dart';

class StudyCompleteScreen extends StatelessWidget {
  const StudyCompleteScreen({super.key});

  @override
  build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color.fromARGB(
                  255,
                  81,
                  116,
                  41,
                ).withValues(alpha: 0.2),
              ),
              child: Icon(
                Icons.check,
                size: 64,
                fontWeight: FontWeight.w100,
                color: const Color.fromARGB(255, 81, 116, 41),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Study completed',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            Text(
              'Thank you for your participation',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
