import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:myproject/game/balatro.dart';
import 'package:myproject/front/ui/gamescreen.dart';
import 'package:myproject/front/ui/menu_overlay.dart';
import 'package:myproject/front/ui/inside_left_bar/leftbox.dart';
import 'package:myproject/front/style/balatro_transition.dart';
import 'package:myproject/back/sevice/audio_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await AudioManager.init();
  } catch (e) {
    debugPrint("Audio init failed globally: $e");
  }

  final game = Balatro();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GameWidget(
        game: game,
        overlayBuilderMap: {
          'menu': (context, game) => MenuOverlay(game: game as Balatro),
          'gamescreen': (context, game) => GameScreen(game: game as Balatro),
          'transition': (context, game) => const BalatroTransition(
            duration: Balatro.transitionDuration,
            child: SizedBox.shrink(),
          ),
        },
        initialActiveOverlays: const ['menu'],
      ),
    ),
  );
}
