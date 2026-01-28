import 'dart:math';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/foundation.dart';

class AudioManager {
  static bool _bgmStarted = false;

  static Future<void> init() async {
    // Preload BGM
    await FlameAudio.audioCache.load('bgm/main_theme.wav');

    // Set SFX folder
    FlameAudio.audioCache.prefix = 'assets/audio/sfx/';

    final files = [
      'chips1.wav',
      'chips2.wav',
      'cardSlide1.wav',
      'sum.wav',
      'mul.wav',
      'card1.wav',
      'button.wav',
      'cancel.wav',
      'win.wav',
      'coin.wav',
    ];

    for (var file in files) {
      try {
        await FlameAudio.audioCache.load(file);
        debugPrint('✅ Loaded audio: $file');
      } catch (e) {
        debugPrint('❌ Failed to load: $file → $e');
      }
    }
  }

  // ---------- SFX ----------
  static void playSfx(String file) {
    FlameAudio.play(file, volume: 1.0);
  }

  static void chips() {
    final i = Random().nextInt(2) + 1;
    playSfx('chips$i.wav');
  }

  static void playCard() => playSfx('cardSlide1.wav');
  static void playSum() => playSfx('sum.wav');
  static void playMul() => playSfx('mul.wav');
  static void drawCard() => playSfx('card1.wav');
  static void playButton() => playSfx('button.wav');
  static void playCancel() => playSfx('cancel.wav');
  static void win() => playSfx('win.wav');
  static void coin() => playSfx('coin.wav');
  static void selectCard() => playSfx('card1.wav');

  // ---------- BGM ----------
  static void playBgm() {
    if (_bgmStarted) return;
    FlameAudio.bgm.play('bgm/main_theme.wav', volume: 0.5);
    _bgmStarted = true;
  }

  static void stopBgm() {
    FlameAudio.bgm.stop();
    _bgmStarted = false;
  }
}
