import 'package:flutter/material.dart';
import 'utils/constants.dart';
import 'utils/theme_notifier.dart';
import 'main.dart' as main_app;
import 'screens/language_select_screen.dart';

class LinguaLearnApp extends StatefulWidget {
  const LinguaLearnApp({super.key});

  @override
  State<LinguaLearnApp> createState() => _LinguaLearnAppState();
}

class _LinguaLearnAppState extends State<LinguaLearnApp> {
  @override
  void initState() {
    super.initState();
    main_app.themeNotifier.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: main_app.themeNotifier.themeMode,
      home: const LanguageSelectScreen(),
    );
  }
}
