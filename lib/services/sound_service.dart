import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import '../utils/app_config.dart';

/// Singleton audio service.
/// AudioPlayer instances are created lazily so the audioplayers platform
/// channel (and its internal timers) is never initialised during widget tests.
class SoundService {
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal();

  // Lazy — created only on first sound playback (never in test mode).
  AudioPlayer? _popPlayer;
  AudioPlayer? _successPlayer;

  bool soundEnabled = true;

  AudioPlayer get _pop => _popPlayer ??= AudioPlayer();
  AudioPlayer get _success => _successPlayer ??= AudioPlayer();

  Future<void> playPop() async {
    if (!soundEnabled || isTestingMode) return;
    try {
      await _pop.stop();
      await _pop.play(AssetSource('audio/pop.wav'));
    } catch (e) {
      debugPrint('Error playing pop sound: $e');
    }
  }

  Future<void> playSuccess() async {
    if (!soundEnabled || isTestingMode) return;
    try {
      await _success.stop();
      await _success.play(AssetSource('audio/success.wav'));
    } catch (e) {
      debugPrint('Error playing success sound: $e');
    }
  }

  void dispose() {
    _popPlayer?.dispose();
    _successPlayer?.dispose();
  }
}
