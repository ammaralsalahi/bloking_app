import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../challenges/quiz_screen.dart';
import '../challenges/exercise_screen.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  bool _showQuiz = true; // Default to Quiz for now

  void _unlock() {
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: _showQuiz
            ? QuizScreen(onUnlock: _unlock)
            : ExerciseScreen(onUnlock: _unlock),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            setState(() {
              _showQuiz = !_showQuiz;
            });
          },
          label: Text(_showQuiz ? 'Switch to Exercise' : 'Switch to Quiz'),
          icon: Icon(_showQuiz ? Icons.fitness_center : Icons.calculate),
        ),
      ),
    );
  }
}
