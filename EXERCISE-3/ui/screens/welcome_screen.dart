import 'package:flutter/material.dart';
class WelcomeScreen extends StatelessWidget {

  final VoidCallback onStart;

  const WelcomeScreen({super.key, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onStart, child: const Text('START'));
  }
}
