import 'dart:math';
import 'package:flutter/material.dart';
import '../data/languages.dart';
import '../services/storage_service.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../models/language_data.dart';

enum QuizQuestionType { multipleChoice, translation, matchWords, fillBlank }

class QuizScreen extends StatefulWidget {
  final String languageCode;
  final LessonContent? lesson;

  const QuizScreen({super.key, required this.languageCode, this.lesson});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  late List<_QuizItem> _questions;
  int _currentIndex = 0;
  int _correctCount = 0;
  bool _showResult = false;
  bool _answered = false;
  int? _selectedAnswer;
  late AnimationController _scoreAnim;

  @override
  void initState() {
    super.initState();
    _generateQuestions();
    _scoreAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
  }

  @override
  void dispose() {
    _scoreAnim.dispose();
    super.dispose();
  }

  void _generateQuestions() {
    List<WordItem> words;
    if (widget.lesson != null) {
      words = widget.lesson!.words;
    } else {
      words = [];
      final all = getContentForLanguage(widget.languageCode);
      for (final entry in all.entries) {
        for (final lesson in entry.value) {
          words.addAll(lesson.words);
        }
      }
      words.shuffle();
    }

    if (words.length > 12) words = words.sublist(0, 12);
    if (words.length < 4) {
      _questions = words.map((w) => _QuizItem(
        type: QuizQuestionType.translation,
        word: w, correctAnswer: w.translation,
      )).toList();
      return;
    }

    final rng = Random();
    _questions = [];

    for (int i = 0; i < words.length; i++) {
      final w = words[i];
      final type = QuizQuestionType.values[i % QuizQuestionType.values.length];

      switch (type) {
        case QuizQuestionType.multipleChoice:
          final wrongOptions = (List<WordItem>.from(words)..removeAt(i))..shuffle();
          final wrong = wrongOptions.take(3).map((x) => x.translation).toList();
          final options = [w.translation, ...wrong]..shuffle();
          _questions.add(_QuizItem(
            type: type,
            word: w,
            question: 'What does "${w.word}" mean?',
            options: options,
            correctAnswer: w.translation,
          ));

        case QuizQuestionType.translation:
          _questions.add(_QuizItem(
            type: type,
            word: w,
            question: 'Translate: "${w.translation}"',
            correctAnswer: w.word,
            options: null,
          ));

        case QuizQuestionType.matchWords:
          final wrongWords = (List<WordItem>.from(words)..removeAt(i))..shuffle();
          final matchOptions = [w, ...wrongWords.take(3)];
          matchOptions.shuffle();
          final matchPairs = matchOptions.map((x) => _MatchPair(
            word: x.word, translation: x.translation,
          )).toList();
          _questions.add(_QuizItem(
            type: type,
            word: w,
            question: 'Match the word with its meaning',
            matchPairs: matchPairs,
            correctAnswer: w.translation,
          ));

        case QuizQuestionType.fillBlank:
          final sentence = w.exampleSentence;
          final blank = '_____';
          final masked = sentence.replaceFirst(RegExp(w.word, caseSensitive: false), blank);
          _questions.add(_QuizItem(
            type: type,
            word: w,
            question: 'Fill in the blank:\n$masked',
            correctAnswer: w.word,
            options: null,
          ));
      }
    }

    _questions.shuffle();
  }

  void _answer(String answer) {
    if (_answered) return;
    setState(() {
      _answered = true;
      final correct = _questions[_currentIndex];
      if (answer.toLowerCase().trim() == correct.correctAnswer.toLowerCase().trim()) {
        _correctCount++;
        _scoreAnim.forward();
      }
      _selectedAnswer = null;
    });
  }

  void _next() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _answered = false;
        _selectedAnswer = null;
      });
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() {
    final progress = StorageService.getProgress();
    progress.totalQuizzesTaken++;
    progress.correctAnswers += _correctCount;
    progress.totalAnswers += _questions.length;
    progress.wordsLearned += _questions.length;
    progress.dailyWordsLearned += _questions.length;
    StorageService.saveProgress(progress);

    if (widget.lesson != null) {
      StorageService.completeLesson(widget.lesson!.id);
    }

    StorageService.saveQuizResult({
      'date': DateTime.now().toIso8601String(),
      'score': _correctCount,
      'total': _questions.length,
      'lesson': widget.lesson?.title ?? 'Mixed',
    });

    setState(() => _showResult = true);
    _scoreAnim.forward();
  }

  @override
  Widget build(BuildContext context) {
    if (_showResult) return _buildResult();

    final q = _questions[_currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson?.title ?? 'Quiz'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / _questions.length,
              minHeight: 4,
              backgroundColor: Colors.transparent,
              valueColor: const AlwaysStoppedAnimation(AppColors.accent),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Question ${_currentIndex + 1}/${_questions.length}', style: const TextStyle(color: AppColors.textSecondary)),
                Row(
                  children: [
                    const Icon(Icons.check_circle, color: AppColors.accent, size: 18),
                    const SizedBox(width: 4),
                    Text('$_correctCount', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.accent)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: _buildQuestion(q),
            ),
            if (_answered) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _selectedAnswer == q.correctAnswer
                    ? AppColors.accent.withAlpha(30)
                    : AppColors.secondary.withAlpha(30),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      _selectedAnswer == q.correctAnswer ? Icons.check_circle : Icons.cancel,
                      color: _selectedAnswer == q.correctAnswer ? AppColors.accent : AppColors.secondary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _selectedAnswer == q.correctAnswer
                          ? 'Correct! 🎉'
                          : 'Incorrect. The answer was: ${q.correctAnswer}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: _selectedAnswer == q.correctAnswer ? AppColors.accent : AppColors.secondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  ),
                  child: Text(_currentIndex < _questions.length - 1 ? 'Next Question' : 'See Results'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(_QuizItem q) {
    switch (q.type) {
      case QuizQuestionType.multipleChoice:
        return _buildMultipleChoice(q);
      case QuizQuestionType.translation:
        return _buildTextInput(q);
      case QuizQuestionType.matchWords:
        return _buildMatchWords(q);
      case QuizQuestionType.fillBlank:
        return _buildTextInput(q);
    }
  }

  Widget _buildMultipleChoice(_QuizItem q) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(q.question ?? '', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        ...(q.options ?? []).map((opt) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: GestureDetector(
            onTap: _answered ? null : () {
              setState(() => _selectedAnswer = opt);
              _answer(opt);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _answered
                  ? (opt == q.correctAnswer ? AppColors.accent.withAlpha(30) : (_selectedAnswer == opt ? AppColors.secondary.withAlpha(20) : null))
                  : null,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _answered
                    ? (opt == q.correctAnswer ? AppColors.accent : (_selectedAnswer == opt ? AppColors.secondary : const Color(0xFFE8E8F0)))
                    : const Color(0xFFE8E8F0),
                  width: _answered && (opt == q.correctAnswer || _selectedAnswer == opt) ? 2 : 1,
                ),
              ),
              child: Row(
                children: [
                  if (_answered && opt == q.correctAnswer)
                    const Icon(Icons.check_circle, color: AppColors.accent, size: 20)
                  else if (_answered && _selectedAnswer == opt)
                    const Icon(Icons.cancel, color: AppColors.secondary, size: 20)
                  else
                    const Icon(Icons.circle_outlined, color: AppColors.textSecondary, size: 20),
                  const SizedBox(width: 12),
                  Text(opt, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        )),
      ],
    );
  }

  Widget _buildTextInput(_QuizItem q) {
    final ctrl = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(q.question ?? '', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        if (!_answered)
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: ctrl,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Type your answer...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E1E36) : const Color(0xFFF8F9FF),
                  ),
                  onSubmitted: (v) {
                    if (v.trim().isNotEmpty) {
                      setState(() => _selectedAnswer = v.trim());
                      _answer(v.trim());
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  if (ctrl.text.trim().isNotEmpty) {
                    setState(() => _selectedAnswer = ctrl.text.trim());
                    _answer(ctrl.text.trim());
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.all(16),
                ),
                child: const Icon(Icons.arrow_forward),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildMatchWords(_QuizItem q) {
    final pairs = q.matchPairs ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(q.question ?? '', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        ...pairs.map((p) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE8E8F0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(p.word, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const Text('⟷', style: TextStyle(color: AppColors.textSecondary)),
                Text(p.translation, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        )),
      ],
    );
  }

  Widget _buildResult() {
    final pct = _correctCount / _questions.length;
    String grade;
    String emoji;
    if (pct >= 0.9) { grade = 'Excellent!'; emoji = '🏆'; }
    else if (pct >= 0.7) { grade = 'Great Job!'; emoji = '🌟'; }
    else if (pct >= 0.5) { grade = 'Good Effort!'; emoji = '👍'; }
    else { grade = 'Keep Practicing!'; emoji = '💪'; }

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Results')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder(
                animation: _scoreAnim,
                builder: (_, child) => Transform.scale(
                  scale: 0.8 + _scoreAnim.value * 0.2,
                  child: child,
                ),
                child: Text(emoji, style: const TextStyle(fontSize: 72)),
              ),
              const SizedBox(height: 16),
              Text(grade, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E1E36) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
                ),
                child: Column(
                  children: [
                    Text('$_correctCount / ${_questions.length}', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.primary)),
                    const SizedBox(height: 8),
                    Text('${(pct * 100).toStringAsFixed(0)}% Accuracy', style: const TextStyle(color: AppColors.textSecondary)),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: pct,
                        minHeight: 8,
                        backgroundColor: const Color(0xFFE8E8F0),
                        valueColor: AlwaysStoppedAnimation(pct >= 0.7 ? AppColors.accent : AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Level: ', style: TextStyle(color: AppColors.textSecondary)),
                  Text(
                    pct >= 0.9 ? '👑 Advanced' : pct >= 0.7 ? '🥈 Intermediate' : '🥉 Beginner',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                ),
                child: const Text('Back to Lessons'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizItem {
  final QuizQuestionType type;
  final WordItem word;
  final String? question;
  final List<String>? options;
  final String correctAnswer;
  final List<_MatchPair>? matchPairs;

  _QuizItem({
    required this.type,
    required this.word,
    this.question,
    this.options,
    required this.correctAnswer,
    this.matchPairs,
  });
}

class _MatchPair {
  final String word;
  final String translation;
  _MatchPair({required this.word, required this.translation});
}
