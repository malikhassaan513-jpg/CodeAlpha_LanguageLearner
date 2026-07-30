import 'package:flutter/material.dart';
import '../data/languages.dart';
import '../services/storage_service.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../models/language_data.dart';

class ProgressScreen extends StatefulWidget {
  final String languageCode;
  const ProgressScreen({super.key, required this.languageCode});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> with TickerProviderStateMixin {
  late UserProgress _progress;
  late AnimationController _barAnim;

  @override
  void initState() {
    super.initState();
    _progress = StorageService.getProgress();
    _barAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _barAnim.forward();
  }

  @override
  void dispose() {
    _barAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final completedLessons = StorageService.getCompletedLessons();
    final allLessons = getContentForLanguage(widget.languageCode);
    final totalLessons = allLessons.values.fold(0, (a, b) => a + b.length);
    final quizResults = StorageService.getQuizResults();

    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _ProgressCard(
                    icon: '🔥',
                    value: '${_progress.currentStreak}',
                    label: 'Day Streak',
                    sub: 'Best: ${_progress.bestStreak}',
                    color: Colors.orange,
                    anim: _barAnim,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ProgressCard(
                    icon: '📖',
                    value: '${completedLessons.length}/$totalLessons',
                    label: 'Lessons',
                    sub: '${totalLessons - completedLessons.length} remaining',
                    color: AppColors.primary,
                    anim: _barAnim,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ProgressCard(
                    icon: '📝',
                    value: '${_progress.wordsLearned}',
                    label: 'Words Learned',
                    sub: 'Keep going!',
                    color: AppColors.secondary,
                    anim: _barAnim,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ProgressCard(
                    icon: '🎯',
                    value: '${_progress.accuracy.toStringAsFixed(0)}%',
                    label: 'Accuracy',
                    sub: '${_progress.correctAnswers}/${_progress.totalAnswers} correct',
                    color: AppColors.accent,
                    anim: _barAnim,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Category Progress', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...allLessons.entries.map((entry) {
              final completed = entry.value.where((l) => completedLessons.contains(l.id)).length;
              final total = entry.value.length;
              final pct = total > 0 ? completed / total : 0.0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E36) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(getCategoryIcon(entry.key), style: const TextStyle(fontSize: 20)),
                          const SizedBox(width: 8),
                          Expanded(child: Text(capitalize(entry.key), style: const TextStyle(fontWeight: FontWeight.w600))),
                          Text('$completed/$total', style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      AnimatedBuilder(
                        animation: _barAnim,
                        builder: (_, child) => ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: pct * _barAnim.value,
                            minHeight: 8,
                            backgroundColor: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0),
                            valueColor: AlwaysStoppedAnimation(pct == 1 ? AppColors.accent : AppColors.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            Text('Awards & Achievements', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(5, (i) {
                  final threshold = (i + 1) * 5;
                  final earned = _progress.currentStreak >= threshold;
                  return Container(
                    width: 90,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: earned
                        ? (isDark ? const Color(0xFF1E1E36) : Colors.white)
                        : (isDark ? const Color(0xFF1A1A2E) : const Color(0xFFF8F9FF)),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: earned ? AppColors.gold : (isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          earned ? getAwards()[i].split(' ')[0] : '🔒',
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(height: 4),
                        Text(getAwards()[i].split(' ')[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                        Text('$threshold days', style: const TextStyle(fontSize: 9, color: AppColors.textSecondary)),
                      ],
                    ),
                  );
                }),
              ),
            ),
            if (quizResults.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text('Recent Quiz Results', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...quizResults.reversed.take(5).map((r) {
                final score = r['score'] as int;
                final total = r['total'] as int;
                final pct = total > 0 ? score / total : 0.0;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E36) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: pct >= 0.7 ? AppColors.accent.withAlpha(30) : AppColors.primary.withAlpha(30),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(child: Text('${(pct * 100).toInt()}%', style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14,
                          color: pct >= 0.7 ? AppColors.accent : AppColors.primary,
                        ))),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r['lesson'] ?? 'Quiz', style: const TextStyle(fontWeight: FontWeight.w600)),
                            Text('$score/$total correct', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final String icon, value, label, sub;
  final Color color;
  final Animation<double> anim;

  const _ProgressCard({required this.icon, required this.value, required this.label, required this.sub, required this.color, required this.anim});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E36) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 8),
          AnimatedBuilder(
            animation: anim,
            builder: (_, child) => Opacity(opacity: anim.value, child: child),
            child: Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          ),
          Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          Text(sub, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
