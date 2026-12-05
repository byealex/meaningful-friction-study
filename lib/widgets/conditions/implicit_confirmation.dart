import 'package:flutter/material.dart';

class ImplicitConfirmation extends StatefulWidget {
  const ImplicitConfirmation({super.key, required this.onConfirm});

  final VoidCallback onConfirm;

  @override
  State<ImplicitConfirmation> createState() => _ImplicitConfirmationState();
}

class _ImplicitConfirmationState extends State<ImplicitConfirmation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onConfirm();
      }
    });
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

    return Listener(
      onPointerDown: (_) {
        _animationController.forward();
      },
      onPointerUp: (_) {
        _animationController.reset();
      },
      onPointerCancel: (_) {
        _animationController.reset();
      },
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return SizedBox(
            width: double.infinity,
            height: buttonSize?.height,
            child: Material(
              color: Colors.black,
              elevation: 1,
              borderRadius: BorderRadius.circular(8),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  Container(color: Colors.black),
                  FractionallySizedBox(
                    widthFactor: _animationController.value,
                    child: Container(
                      color: const Color.fromARGB(255, 85, 85, 85),
                    ),
                  ),
                  Center(
                    child: Text(
                      'Hold to confirm',
                      style: Theme.of(context).textTheme.labelLarge
                          ?.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
