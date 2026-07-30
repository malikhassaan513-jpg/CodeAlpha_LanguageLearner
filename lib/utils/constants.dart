import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF6C63FF);
  static const secondary = Color(0xFFFF6584);
  static const accent = Color(0xFF00D9A6);
  static const background = Color(0xFFF8F9FF);
  static const darkBg = Color(0xFF1A1A2E);
  static const cardBg = Color(0xFFFFFFFF);
  static const darkCard = Color(0xFF16213E);
  static const textPrimary = Color(0xFF1A1A2E);
  static const textSecondary = Color(0xFF6C757D);
  static const darkText = Color(0xFFE8E8F0);
  static const success = Color(0xFF00B894);
  static const warning = Color(0xFFFDCB6E);
  static const error = Color(0xFFE84393);
  static const gold = Color(0xFFFFD700);
  static const silver = Color(0xFFC0C0C0);
  static const bronze = Color(0xFFCD7F32);
}

class AppStrings {
  static const appName = 'LinguaLearn';
  static const selectLanguage = 'Select a Language';
  static const learning = 'Learning';
  static const myProgress = 'My Progress';
  static const savedWords = 'Saved Words';
  static const flashcards = 'Flashcards';
  static const quiz = 'Quiz';
  static const lessons = 'Lessons';
  static const dailyGoal = 'Daily Goal';
  static const streak = 'Day Streak';
  static const wordsLearned = 'Words Learned';
  static const lessonsCompleted = 'Lessons Completed';
  static const accuracy = 'Accuracy';
  static const level = 'Level';
  static const award = 'Award';
  static const flipCard = 'Tap to flip';
}

class AppThemes {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.cardBg,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.darkCard,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
