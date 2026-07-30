import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/language_data.dart';

class StorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static UserProgress getProgress() {
    final data = _prefs.getString('userProgress');
    if (data == null) return UserProgress();
    return UserProgress.fromJson(jsonDecode(data));
  }

  static Future<void> saveProgress(UserProgress progress) async {
    await _prefs.setString('userProgress', jsonEncode(progress.toJson()));
  }

  static List<WordItem> getSavedWords() {
    final data = _prefs.getString('savedWords');
    if (data == null) return [];
    final list = jsonDecode(data) as List;
    return list.map((e) => WordItem.fromJson(e)).toList();
  }

  static Future<void> saveWord(WordItem word) async {
    final words = getSavedWords();
    if (words.any((w) => w.word == word.word)) return;
    words.add(word);
    await _prefs.setString('savedWords', jsonEncode(words.map((w) => w.toJson()).toList()));
  }

  static Future<void> removeWord(String word) async {
    final words = getSavedWords();
    words.removeWhere((w) => w.word == word);
    await _prefs.setString('savedWords', jsonEncode(words.map((w) => w.toJson()).toList()));
  }

  static String getTheme() {
    return _prefs.getString('appTheme') ?? 'light';
  }

  static Future<void> setTheme(String theme) async {
    await _prefs.setString('appTheme', theme);
  }

  static String getSelectedLanguage() {
    return _prefs.getString('selectedLanguage') ?? 'spanish';
  }

  static Future<void> setSelectedLanguage(String lang) async {
    await _prefs.setString('selectedLanguage', lang);
  }

  static Set<String> getCompletedLessons() {
    final data = _prefs.getString('completedLessons');
    if (data == null) return {};
    return (jsonDecode(data) as List).cast<String>().toSet();
  }

  static Future<void> completeLesson(String id) async {
    final completed = getCompletedLessons();
    completed.add(id);
    await _prefs.setString('completedLessons', jsonEncode(completed.toList()));
  }

  static List<Map<String, dynamic>> getQuizResults() {
    final data = _prefs.getString('quizResults');
    if (data == null) return [];
    return (jsonDecode(data) as List).cast<Map<String, dynamic>>();
  }

  static Future<void> saveQuizResult(Map<String, dynamic> result) async {
    final results = getQuizResults();
    results.add(result);
    await _prefs.setString('quizResults', jsonEncode(results));
  }

  static Future<void> resetAll() async {
    await _prefs.clear();
  }
}
