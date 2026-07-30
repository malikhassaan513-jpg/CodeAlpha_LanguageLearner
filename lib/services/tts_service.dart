import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> speak(String text, {String language = 'es-ES'}) async {
    try {
      await _tts.setLanguage(language);
      await _tts.setSpeechRate(0.5);
      await _tts.setPitch(1.0);
      await _tts.speak(text);
    } catch (e) {
      // TTS not available, silently fail
    }
  }

  static Future<void> stop() async {
    await _tts.stop();
  }
}
