import 'package:flutter/material.dart';

class GameOverOverlay extends StatelessWidget {
  final VoidCallback onNewGame;
  final VoidCallback onQuit;

  const GameOverOverlay({
    super.key,
    required this.onNewGame,
    required this.onQuit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.85),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "You Lose",
              style: TextStyle(
                fontFamily: 'balatro',
                color: Colors.red,
                fontSize: 60,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: onNewGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: const Text("New Game", style: TextStyle(color: Colors.white, fontSize: 20, fontFamily: 'balatro')),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: onQuit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: const Text("Quit", style: TextStyle(color: Colors.white, fontSize: 20, fontFamily: 'balatro')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}