import 'package:app/study/study_controller.dart';
import 'package:flutter/material.dart';

class ExplicitConfirmation extends StatefulWidget {
  const ExplicitConfirmation({super.key, required this.onConfirm});

  final VoidCallback onConfirm;

  @override
  State<ExplicitConfirmation> createState() => _ExplicitConfirmationState();
}

class _ExplicitConfirmationState extends State<ExplicitConfirmation> {
  String _response = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Why does this goal matter to you?'),
        const SizedBox(height: 12),
        TextField(
          onChanged: (value) {
            setState(() {
              _response = value;
            });
          },
          maxLines: 3,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(
                width: 1,
                color: Color.fromARGB(255, 185, 185, 185),
              ),
            ),
            hintText: 'Type your response here...',
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _response.trim().isNotEmpty
                ? () {
                    explicitReflection = _response.trim();
                    widget.onConfirm();
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Confirm goal'),
          ),
        ),
      ],
    );
  }
}
