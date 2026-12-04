import 'package:app/study/study_controller.dart';
import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.goal,
    required this.condition,
    required this.onContinue,
  });

  final String goal;
  final StudyCondition condition;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Center(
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
          Text('Goal set', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          Text(goal, style: Theme.of(context).textTheme.bodyMedium),
          const Spacer(),
          condition != StudyCondition.postCommit
              ? ContinueButton(onContinue: onContinue)
              : LoadingButton(onContinue: onContinue),
        ],
      ),
    );
  }
}

class ContinueButton extends StatelessWidget {
  const new({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onContinue,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text('Continue'),
      ),
    );
  }
}

class LoadingButton extends StatefulWidget {
  const new({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  State<LoadingButton> createState() => _LoadingButtonState();
}

class _LoadingButtonState extends State<LoadingButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final buttonSize = ElevatedButtonTheme.of(context).style?.fixedSize
        ?.resolve(const <WidgetState>{});

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return SizedBox(
          width: double.infinity,
          height: buttonSize?.height,
          child: Material(
            color: Colors.transparent,
            elevation: 1,
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.hardEdge,
            child: InkWell(
              onTap: _animationController.isCompleted
                  ? widget.onContinue
                  : null,
              child: Stack(
                children: [
                  Container(color: Color(0xFF888888)),
                  FractionallySizedBox(
                    widthFactor: _animationController.value,
                    child: Container(color: Colors.black),
                  ),
                  Center(
                    child: Text(
                      'Continue',
                      style: Theme.of(context).textTheme.labelLarge
                          ?.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
