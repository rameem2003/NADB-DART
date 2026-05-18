class Question {
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  int? _userAnswerIndex;

  Question({
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
  });

  bool get isCorrect => _userAnswerIndex == correctAnswerIndex;
  bool get isAnswered => _userAnswerIndex != null;

  void answer(int index) {
    if (!isAnswered) {
      _userAnswerIndex = index;
    }
  }
}

class QuizResult {
  final int score;
  final int total;

  QuizResult(this.score, this.total);

  String get summery => 'You scored $score out of $total';
}

class QuizEngine {
  final List<Question> _questions;
  int _currentIndex = 0;

  QuizEngine(this._questions);

  // factory
  factory QuizEngine.demo() {
    return QuizEngine([
      Question(
        text: 'What is the capital of France?',
        options: ['Berlin', 'Madrid', 'Paris', 'Rome'],
        correctAnswerIndex: 2,
      ),
      Question(
        text: 'What is 2 + 2?',
        options: ['3', '4', '5', '6'],
        correctAnswerIndex: 1,
      ),
    ]);
  }

  Question get currentQuestion => _questions[_currentIndex];
  bool get hasNext => _currentIndex < _questions.length - 1;
  bool get isFinished => _currentIndex >= _questions.length - 1;

  void submitAnswer(int index) {
    currentQuestion.answer(index);
    if (hasNext) {
      _currentIndex++;
    }
  }

  QuizResult get result {
    int score = _questions.where((q) => q.isCorrect).length;
    return QuizResult(score, _questions.length);
  }
}

void main() {}
