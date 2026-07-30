class WordItem {
  final String word;
  final String translation;
  final String pronunciation;
  final String exampleSentence;
  final String? exampleTranslation;

  WordItem({
    required this.word,
    required this.translation,
    required this.pronunciation,
    required this.exampleSentence,
    this.exampleTranslation,
  });

  Map<String, dynamic> toJson() => {
    'word': word,
    'translation': translation,
    'pronunciation': pronunciation,
    'exampleSentence': exampleSentence,
    'exampleTranslation': exampleTranslation,
  };

  factory WordItem.fromJson(Map<String, dynamic> json) => WordItem(
    word: json['word'],
    translation: json['translation'],
    pronunciation: json['pronunciation'],
    exampleSentence: json['exampleSentence'],
    exampleTranslation: json['exampleTranslation'],
  );
}

class LessonContent {
  final String id;
  final String title;
  final String description;
  final String category;
  final int level;
  final List<WordItem> words;
  final String? grammarRule;
  final String? grammarExplanation;

  LessonContent({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.words,
    this.grammarRule,
    this.grammarExplanation,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String type;
  final String? explanation;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    this.type = 'multiple_choice',
    this.explanation,
  });
}

class UserProgress {
  int lessonsCompleted;
  int wordsLearned;
  int totalQuizzesTaken;
  int correctAnswers;
  int totalAnswers;
  int currentStreak;
  int bestStreak;
  int currentLevel;
  String lastActiveDate;
  Map<String, int> categoryProgress;
  Map<String, int> levelAwards;
  int dailyWordsLearned;
  int dailyGoal;

  UserProgress({
    this.lessonsCompleted = 0,
    this.wordsLearned = 0,
    this.totalQuizzesTaken = 0,
    this.correctAnswers = 0,
    this.totalAnswers = 0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.currentLevel = 1,
    String? lastActiveDate,
    Map<String, int>? categoryProgress,
    Map<String, int>? levelAwards,
    this.dailyWordsLearned = 0,
    this.dailyGoal = 10,
  }) : lastActiveDate = lastActiveDate ?? DateTime.now().toIso8601String().split('T')[0],
       categoryProgress = categoryProgress ?? {},
       levelAwards = levelAwards ?? {};

  double get accuracy => totalAnswers > 0 ? correctAnswers / totalAnswers * 100 : 0;

  Map<String, dynamic> toJson() => {
    'lessonsCompleted': lessonsCompleted,
    'wordsLearned': wordsLearned,
    'totalQuizzesTaken': totalQuizzesTaken,
    'correctAnswers': correctAnswers,
    'totalAnswers': totalAnswers,
    'currentStreak': currentStreak,
    'bestStreak': bestStreak,
    'currentLevel': currentLevel,
    'lastActiveDate': lastActiveDate,
    'categoryProgress': categoryProgress,
    'levelAwards': levelAwards,
    'dailyWordsLearned': dailyWordsLearned,
    'dailyGoal': dailyGoal,
  };

  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
    lessonsCompleted: json['lessonsCompleted'] ?? 0,
    wordsLearned: json['wordsLearned'] ?? 0,
    totalQuizzesTaken: json['totalQuizzesTaken'] ?? 0,
    correctAnswers: json['correctAnswers'] ?? 0,
    totalAnswers: json['totalAnswers'] ?? 0,
    currentStreak: json['currentStreak'] ?? 0,
    bestStreak: json['bestStreak'] ?? 0,
    currentLevel: json['currentLevel'] ?? 1,
    lastActiveDate: json['lastActiveDate'],
    categoryProgress: Map<String, int>.from(json['categoryProgress'] ?? {}),
    levelAwards: Map<String, int>.from(json['levelAwards'] ?? {}),
    dailyWordsLearned: json['dailyWordsLearned'] ?? 0,
    dailyGoal: json['dailyGoal'] ?? 10,
  );
}
