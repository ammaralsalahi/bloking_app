import 'package:flutter/material.dart';
import 'quiz_service.dart';

class QuizScreen extends StatefulWidget {
  final VoidCallback onUnlock;

  const QuizScreen({super.key, required this.onUnlock});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final QuizService _quizService = QuizService();
  late QuizQuestion _currentQuestion;
  int _score = 0;
  static const int _requiredScore = 3;

  @override
  void initState() {
    super.initState();
    _loadNextQuestion();
  }

  void _loadNextQuestion() {
    setState(() {
      _currentQuestion = _quizService.generateMathQuestion();
    });
  }

  void _checkAnswer(String selected) {
    if (selected == _currentQuestion.answer) {
      _score++;
      if (_score >= _requiredScore) {
        widget.onUnlock();
      } else {
        _loadNextQuestion();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Wrong! Try again.')),
      );
      _score = 0; // Reset score on failure
      _loadNextQuestion();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Solve $_requiredScore questions to unlock',
                style: const TextStyle(color: Colors.white70, fontSize: 18),
              ),
              const SizedBox(height: 10),
              Text(
                'Score: $_score / $_requiredScore',
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              Text(
                _currentQuestion.question,
                style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 60),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 1.5,
                children: _currentQuestion.options.map((option) {
                  return ElevatedButton(
                    onPressed: () => _checkAnswer(option),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.deepPurple,
                      textStyle: const TextStyle(fontSize: 24),
                    ),
                    child: Text(option),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
