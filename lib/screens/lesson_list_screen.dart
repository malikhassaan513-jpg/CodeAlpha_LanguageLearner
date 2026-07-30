import 'package:flutter/material.dart';
import '../data/languages.dart';
import '../services/storage_service.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../models/language_data.dart';
import 'flashcard_screen.dart';
import 'quiz_screen.dart';

class LessonListScreen extends StatefulWidget {
  final String languageCode;
  final String category;
  const LessonListScreen({super.key, required this.languageCode, required this.category});

  @override
  State<LessonListScreen> createState() => _LessonListScreenState();
}

class _LessonListScreenState extends State<LessonListScreen> with TickerProviderStateMixin {
  String _difficulty = 'all';

  List<LessonContent> get _lessons {
    final all = getContentForLanguage(widget.languageCode)[widget.category] ?? [];
    if (_difficulty == 'all') return all;
    final maxLevel = _difficulty == 'beginner' ? 3 : (_difficulty == 'intermediate' ? 6 : 9);
    final minLevel = _difficulty == 'beginner' ? 1 : (_difficulty == 'intermediate' ? 4 : 7);
    return all.where((l) => l.level >= minLevel && l.level <= maxLevel).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final completed = StorageService.getCompletedLessons();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(getCategoryIcon(widget.category)),
            const SizedBox(width: 8),
            Text(capitalize(widget.category)),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['all', 'beginner', 'intermediate', 'advanced'].map((d) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(capitalize(d)),
                    selected: _difficulty == d,
                    onSelected: (_) => setState(() => _difficulty = d),
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(color: _difficulty == d ? Colors.white : null),
                  ),
                )).toList(),
              ),
            ),
          ),
          Expanded(
            child: _lessons.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('📚', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 8),
                      Text('No lessons found', style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _lessons.length,
                  itemBuilder: (_, i) {
                    final lesson = _lessons[i];
                    final isCompleted = completed.contains(lesson.id);
                    return _LessonCard(
                      lesson: lesson,
                      isCompleted: isCompleted,
                      onStart: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (_) => FlashcardScreen(languageCode: widget.languageCode, lesson: lesson),
                        ));
                      },
                      onQuiz: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (_) => QuizScreen(languageCode: widget.languageCode, lesson: lesson),
                        ));
                      },
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final LessonContent lesson;
  final bool isCompleted;
  final VoidCallback onStart, onQuiz;

  const _LessonCard({required this.lesson, required this.isCompleted, required this.onStart, required this.onQuiz});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: isDark ? const Color(0xFF1E1E36) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onStart,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isCompleted ? AppColors.accent : (isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    color: isCompleted ? AppColors.accent.withAlpha(30) : AppColors.primary.withAlpha(30),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(isCompleted ? '✅' : '${lesson.level}', style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold,
                      color: isCompleted ? AppColors.accent : AppColors.primary,
                    )),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.w600))),
                          if (isCompleted) const Icon(Icons.check_circle, color: AppColors.accent, size: 18),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(lesson.description, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(getDifficultyLabel(lesson.level), style: TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w500)),
                          const SizedBox(width: 8),
                          Text('${lesson.words.length} words', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  children: [
                    Icon(Icons.play_circle_fill, color: AppColors.primary, size: 28),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: onQuiz,
                      child: Text('Quiz', style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
