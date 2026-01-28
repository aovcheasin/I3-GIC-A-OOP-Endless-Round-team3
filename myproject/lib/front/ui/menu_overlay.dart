import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';
import 'package:myproject/front/style/button.dart';
import 'package:myproject/back/sevice/audio_manager.dart';
import 'dart:io';

class MenuOverlay extends StatelessWidget {
  final Balatro game;

  const MenuOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Endless Round",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'balatro',
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _menubar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menubar() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 28, 27, 27),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // PLAY button
          StatefulMenuButton(
            text: "PLAY",
            color: Colors.blueAccent,
            onTap: () {
              AudioManager.playButton();
              game.startGame();
            },
          ),
          const SizedBox(width: 8),

          // LOAD button
          StatefulMenuButton(
            text: "LOAD",
            color: Colors.orange,
            onTap: () {
              AudioManager.playButton();
              game.loadgamesave();
            },
          ),
          const SizedBox(width: 8),

          StatefulMenuButton(
            text: "QUIT",
            color: Colors.green,
            onTap: () {
              AudioManager.playButton();
              exit(0);
            },
          ),
        ],
      ),
    );
  }
}
