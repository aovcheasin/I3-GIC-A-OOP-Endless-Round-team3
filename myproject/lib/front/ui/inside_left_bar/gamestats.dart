import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';

class GameStats extends StatelessWidget {
  final Balatro game;

  const GameStats({
    super.key,
    required this.game,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 330,
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatBox("Hands", "${game.hands}", const Color.fromARGB(255, 37, 35, 35)),
          _buildStatBox("Discards", "${game.discards}", const Color.fromARGB(255, 37, 35, 35)),
          _buildStatBox("Round", "${game.round}/${game.bossround}", const Color.fromARGB(255, 40, 37, 37)),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color color) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: 100,
          height: 70,
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white, width: 2),
          ),
          alignment: Alignment.center,
          child: Text(
            value,
            style: const TextStyle(
              fontFamily: 'balatro',
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Positioned(
          top: 0,
          child: Text(
            label,
            style: const TextStyle(
              fontFamily: 'balatro',
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(offset: Offset(1.5, 1.5), color: Colors.black),
                Shadow(offset: Offset(-1.5, -1.5), color: Colors.black),
                Shadow(offset: Offset(1.5, -1.5), color: Colors.black),
                Shadow(offset: Offset(-1.5, 1.5), color: Colors.black),
              ],
            ),
          ),
        ),
      ],
    );
  }
}