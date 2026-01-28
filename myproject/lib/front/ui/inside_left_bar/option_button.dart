import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';

class OptionButton extends StatelessWidget {
  final Balatro game;
  final double width;
  final double height;

  const OptionButton({
    super.key,
    required this.game,
    this.width = 160,
    this.height = 150,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: () {
          _showOptionsDialog(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE69F00), 
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text(
          "Options",
          style: TextStyle(
            fontFamily: 'balatro',
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _showOptionsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2528),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Options",
                  style: TextStyle(
                    fontFamily: 'balatro',
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                _buildOptionButton(context, "Resume", Colors.blue, () {
                  Navigator.of(context).pop();
                }),
                const SizedBox(height: 10),
                _buildOptionButton(context, "Save", Colors.green, () {
                  _saveGame(context);
                }),
                const SizedBox(height: 10),
                _buildOptionButton(context, "Quit", Colors.red, () {
                  Navigator.of(context).pop();
                  game.returnToMenu();
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionButton(BuildContext context, String text, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'balatro',
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Future<void> _saveGame(BuildContext context) async {
      try {
        await game.saveGame();
        debugPrint("Game saved manually.");

        if (context.mounted) {
          Navigator.of(context).pop();
        }
      } catch (e) {
        debugPrint("Error saving game: $e");
      }
    }
}