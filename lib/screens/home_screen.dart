import 'package:flutter/material.dart';
import '../data/languages.dart';
import '../services/storage_service.dart';
import '../services/streak_service.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../models/language_data.dart';
import 'lesson_list_screen.dart';
import 'flashcard_screen.dart';
import 'quiz_screen.dart';
import 'saved_words_screen.dart';
import 'progress_screen.dart';
import '../main.dart' as main_app;
import 'language_select_screen.dart';

class HomeScreen extends StatefulWidget {
  final String languageCode;
  const HomeScreen({super.key, required this.languageCode});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late UserProgress _progress;
  late AnimationController _streakAnim;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _progress = StorageService.getProgress();
    _updateStreak();
    _streakAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.05).animate(CurvedAnimation(parent: _streakAnim, curve: Curves.easeInOut));
    _streakAnim.repeat(reverse: true);
  }

  void _updateStreak() {
    final today = StreakService.todayDate;
    if (_progress.lastActiveDate == today) return;
    if (StreakService.isConsecutiveDay(_progress.lastActiveDate)) {
      _progress.currentStreak++;
      _progress.dailyWordsLearned = 0;
    } else if (_progress.lastActiveDate != today) {
      _progress.currentStreak = 1;
      _progress.dailyWordsLearned = 0;
    }
    if (_progress.currentStreak > _progress.bestStreak) {
      _progress.bestStreak = _progress.currentStreak;
    }
    _progress.lastActiveDate = today;
    StorageService.saveProgress(_progress);
  }

  @override
  void dispose() {
    _streakAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final langName = LanguageContent.languageNames[widget.languageCode] ?? widget.languageCode;
    final totalLessons = getContentForLanguage(widget.languageCode).values.fold(0, (a, b) => a + b.length);
    final completedLessons = StorageService.getCompletedLessons().length;
    final savedWords = StorageService.getSavedWords().length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('👋 ¡Hola!', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary)),
                      Text('Keep Learning', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, color: AppColors.textSecondary),
                        onPressed: () => main_app.themeNotifier.toggle(),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageSelectScreen())),
                        child: Text(langName, style: const TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _StreakCard(progress: _progress, pulseAnim: _pulseAnim),
              const SizedBox(height: 20),
              Row(
                children: [
                  _StatCard(icon: '📖', value: '$completedLessons/$totalLessons', label: AppStrings.lessonsCompleted, color: AppColors.primary),
                  const SizedBox(width: 12),
                  _StatCard(icon: '📝', value: '${_progress.wordsLearned}', label: AppStrings.wordsLearned, color: AppColors.secondary),
                  const SizedBox(width: 12),
                  _StatCard(icon: '🎯', value: '${_progress.accuracy.toStringAsFixed(0)}%', label: AppStrings.accuracy, color: AppColors.accent),
                ],
              ),
              const SizedBox(height: 24),
              Text(AppStrings.lessons, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _DailyGoalProgress(progress: _progress),
              const SizedBox(height: 16),
              _QuickActions(languageCode: widget.languageCode),
              const SizedBox(height: 24),
              Text('Categories', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...getContentForLanguage(widget.languageCode).entries.map((entry) => _CategoryCard(
                category: entry.key,
                count: entry.value.length,
                completed: entry.value.where((l) => StorageService.getCompletedLessons().contains(l.id)).length,
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => LessonListScreen(languageCode: widget.languageCode, category: entry.key),
                  ));
                },
              )),
            ],
          ),
        ),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final UserProgress progress;
  final Animation<double> pulseAnim;

  const _StreakCard({required this.progress, required this.pulseAnim});

  @override
  Widget build(BuildContext context) {
    final streakLevel = progress.currentStreak ~/ 5 + 1;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.primary, AppColors.primary.withAlpha(180)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: pulseAnim,
            builder: (_, child) => Transform.scale(scale: pulseAnim.value, child: child),
            child: Text(streakLevel >= 3 ? '🔥' : '⭐', style: const TextStyle(fontSize: 40)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${progress.currentStreak} Day Streak!', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(getAwards()[streakLevel > 5 ? 4 : streakLevel - 1], style: const TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (progress.currentStreak % 5) / 5.0,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String icon, value, label;
  final Color color;

  const _StatCard({required this.icon, required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E36) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _DailyGoalProgress extends StatelessWidget {
  final UserProgress progress;
  const _DailyGoalProgress({required this.progress});

  @override
  Widget build(BuildContext context) {
    final pct = (progress.dailyWordsLearned / progress.dailyGoal).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E1E36) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('🎯 Daily Goal', style: TextStyle(fontWeight: FontWeight.w600)),
              Text('${progress.dailyWordsLearned}/${progress.dailyGoal} words', style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 10,
              backgroundColor: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0),
              valueColor: const AlwaysStoppedAnimation(AppColors.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  final String languageCode;
  const _QuickActions({required this.languageCode});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _ActionButton(icon: '🃏', label: 'Flashcards', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FlashcardScreen(languageCode: languageCode))))),
        const SizedBox(width: 8),
        Expanded(child: _ActionButton(icon: '📝', label: 'Quiz', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen(languageCode: languageCode))))),
        const SizedBox(width: 8),
        Expanded(child: _ActionButton(icon: '💾', label: AppStrings.savedWords, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SavedWordsScreen())))),
        const SizedBox(width: 8),
        Expanded(child: _ActionButton(icon: '📊', label: AppStrings.myProgress, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProgressScreen(languageCode: languageCode))))),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String icon, label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E36) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String category;
  final int count, completed;
  final VoidCallback onTap;

  const _CategoryCard({required this.category, required this.count, required this.completed, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pct = count > 0 ? completed / count : 0.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: isDark ? const Color(0xFF1E1E36) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
            ),
            child: Row(
              children: [
                Text(getCategoryIcon(category), style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(capitalize(category), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                      const SizedBox(height: 4),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: pct,
                          minHeight: 6,
                          backgroundColor: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0),
                          valueColor: AlwaysStoppedAnimation(pct == 1 ? AppColors.accent : AppColors.primary),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('$completed/$count lessons', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text('${(pct * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
