import 'package:flutter/material.dart';
import '../data/languages.dart';
import '../services/storage_service.dart';
import '../services/tts_service.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../models/language_data.dart';

class FlashcardScreen extends StatefulWidget {
  final String languageCode;
  final LessonContent? lesson;

  const FlashcardScreen({super.key, required this.languageCode, this.lesson});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> with TickerProviderStateMixin {
  late PageController _pageCtrl;
  late List<WordItem> _words;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    if (widget.lesson != null) {
      _words = widget.lesson!.words;
    } else {
      final allLessons = getContentForLanguage(widget.languageCode);
      _words = [];
      for (final entry in allLessons.entries) {
        for (final lesson in entry.value) {
          _words.addAll(lesson.words);
        }
      }
      _words.shuffle();
    }
    _pageCtrl = PageController();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_words.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Flashcards')),
        body: const Center(child: Text('No words available', style: TextStyle(color: AppColors.textSecondary))),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson?.title ?? 'Flashcards'),
        actions: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withAlpha(30),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('${_currentIndex + 1}/${_words.length}', style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageCtrl,
              itemCount: _words.length,
              onPageChanged: (i) => setState(() => _currentIndex = i),
              itemBuilder: (_, i) => _FlashCard(word: _words[i], languageCode: widget.languageCode),
            ),
          ),
          _BottomNav(
            currentIndex: _currentIndex,
            total: _words.length,
            onPrev: () {
              if (_currentIndex > 0) _pageCtrl.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
            },
            onNext: () {
              if (_currentIndex < _words.length - 1) {
                _pageCtrl.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
              }
            },
            word: _words[_currentIndex],
          ),
        ],
      ),
    );
  }
}

class _FlashCard extends StatefulWidget {
  final WordItem word;
  final String languageCode;

  const _FlashCard({required this.word, required this.languageCode});

  @override
  State<_FlashCard> createState() => _FlashCardState();
}

class _FlashCardState extends State<_FlashCard> with TickerProviderStateMixin {
  bool _isFlipped = false;
  late AnimationController _flipCtrl;
  late Animation<double> _flipAnim;

  @override
  void initState() {
    super.initState();
    _flipCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _flipAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _flipCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _flipCtrl.dispose();
    super.dispose();
  }

  void _flip() {
    if (_isFlipped) {
      _flipCtrl.reverse();
    } else {
      _flipCtrl.forward();
    }
    _isFlipped = !_isFlipped;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final word = widget.word;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: GestureDetector(
        onTap: _flip,
        child: AnimatedBuilder(
          animation: _flipAnim,
          builder: (_, child) {
            final isFront = _flipAnim.value < 0.5;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateY(_flipAnim.value * 3.14159),
              child: isFront ? _buildFront(isDark, word) : _buildBack(isDark, word),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFront(bool isDark, WordItem word) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primary.withAlpha(200)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.primary.withAlpha(60), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('🇪🇸', style: TextStyle(fontSize: 36)),
              const SizedBox(height: 20),
              Text(word.word, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                child: Text('/${word.pronunciation}/', style: const TextStyle(color: Colors.white70, fontSize: 16, fontStyle: FontStyle.italic)),
              ),
              const SizedBox(height: 24),
              Icon(Icons.touch_app, color: Colors.white54, size: 28),
              const SizedBox(height: 8),
              Text(AppStrings.flipCard, style: const TextStyle(color: Colors.white54, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBack(bool isDark, WordItem word) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E36) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFE8E8F0)),
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()..rotateY(3.14159),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🇬🇧', style: TextStyle(fontSize: 36)),
            const SizedBox(height: 16),
            Text(word.translation, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.textPrimary), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2A2A4A) : const Color(0xFFF8F9FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text('💬 Example', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 4),
                  Text(word.exampleSentence, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 15), textAlign: TextAlign.center),
                  if (word.exampleTranslation != null) ...[
                    const SizedBox(height: 4),
                    Text(word.exampleTranslation!, style: TextStyle(fontSize: 13, color: AppColors.textSecondary), textAlign: TextAlign.center),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.volume_up, color: AppColors.primary),
                  onPressed: () => TTSService.speak(word.word),
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark_border, color: AppColors.secondary),
                  onPressed: () {
                    StorageService.saveWord(word);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Word saved!')));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex, total;
  final VoidCallback onPrev, onNext;
  final WordItem word;

  const _BottomNav({required this.currentIndex, required this.total, required this.onPrev, required this.onNext, required this.word});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: currentIndex > 0 ? onPrev : null, icon: const Icon(Icons.arrow_back_ios), color: currentIndex > 0 ? null : AppColors.textSecondary),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.volume_up, color: AppColors.primary),
                    onPressed: () => TTSService.speak(word.word),
                    tooltip: 'Listen',
                  ),
                  IconButton(
                    icon: const Icon(Icons.favorite_border, color: AppColors.secondary),
                    onPressed: () {
                      StorageService.saveWord(word);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved!')));
                    },
                    tooltip: 'Save word',
                  ),
                ],
              ),
            ],
          ),
          IconButton(onPressed: currentIndex < total - 1 ? onNext : null, icon: const Icon(Icons.arrow_forward_ios), color: currentIndex < total - 1 ? null : AppColors.textSecondary),
        ],
      ),
    );
  }
}
