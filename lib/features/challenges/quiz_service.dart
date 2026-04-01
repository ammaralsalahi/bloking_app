import 'dart:math';

enum QuizType { math, logic }

class QuizQuestion {
  final String question;
  final String answer;
  final List<String> options;

  QuizQuestion({required this.question, required this.answer, required this.options});
}

class QuizService {
  final Random _random = Random();

  QuizQuestion generateMathQuestion() {
    final a = _random.nextInt(20) + 1;
    final b = _random.nextInt(20) + 1;
    final isAddition = _random.nextBool();
    
    final result = isAddition ? a + b : a * b;
    final operator = isAddition ? '+' : 'x';
    
    final correctAnswer = result.toString();
    final options = <String>{correctAnswer};
    
    while (options.length < 4) {
      final wrong = isAddition 
          ? (result + _random.nextInt(10) - 5) 
          : (result + _random.nextInt(20) - 10);
      if (wrong > 0) options.add(wrong.toString());
    }

    final shuffledOptions = options.toList()..shuffle();

    return QuizQuestion(
      question: '$a $operator $b = ?',
      answer: correctAnswer,
      options: shuffledOptions,
    );
  }
}
