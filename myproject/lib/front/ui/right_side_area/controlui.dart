import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';

class ControlUI extends StatefulWidget {
  final Balatro game;
  final VoidCallback onPlay;
  final VoidCallback onDiscard;
  const ControlUI({super.key, required this.game, required this.onPlay, required this.onDiscard});

  @override
  State<ControlUI> createState() => _ControlUIState();
}

class _ControlUIState extends State<ControlUI> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          bottom: 20, 
          left: 300,
          right: 0,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 250,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A90E2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          8.0,
                        ), // Adjust this value for less rounded corners
                      ),
                    ),
                    onPressed: () {
                      widget.onPlay();
                    },
                    child: const Text(
                      "PLAY",
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'balatro',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                SizedBox(
                  width: 250,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, // Example color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          8.0,
                        ),
                      ),
                    ),
                    onPressed: () {
                      widget.onDiscard();
                    },
                    child: const Text(
                      "DISCARD",
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'balatro',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
