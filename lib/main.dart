import 'package:flutter/material.dart';
import 'app.dart';
import 'services/storage_service.dart';
import 'utils/theme_notifier.dart';

final ThemeNotifier themeNotifier = ThemeNotifier();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const LinguaLearnApp());
}
