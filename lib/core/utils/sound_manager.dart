// core/utils/sound_manager.dart
import 'package:audioplayers/audioplayers.dart';
import '../constants/app_constants.dart';

class SoundManager {
  static final AudioPlayer _clickPlayer = AudioPlayer();
  static final AudioPlayer _errorPlayer = AudioPlayer();
  
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;
    
    try {
      await _clickPlayer.setSource(AssetSource(AppConstants.buttonClickSound));
      await _errorPlayer.setSource(AssetSource(AppConstants.errorSound));
      _initialized = true;
    } catch (e) {
      // Silently fail if sounds can't be loaded
    }
  }

  static Future<void> playClick() async {
    if (!_initialized) await initialize();
    
    try {
      await _clickPlayer.stop();
      await _clickPlayer.resume();
    } catch (e) {
      // Silently fail
    }
  }

  static Future<void> playError() async {
    if (!_initialized) await initialize();
    
    try {
      await _errorPlayer.stop();
      await _errorPlayer.resume();
    } catch (e) {
      // Silently fail
    }
  }

  static void dispose() {
    _clickPlayer.dispose();
    _errorPlayer.dispose();
  }
}