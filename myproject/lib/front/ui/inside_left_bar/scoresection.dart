import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';

class ScoreSection extends StatelessWidget {
  final Balatro game;

  const ScoreSection({
    super.key,
    required this.game,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 62, 46, 7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Score at least",
            style: TextStyle(
              color: Colors.white70,
              fontFamily: 'balatro',
              height: 1,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 4),

          Row(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              const Icon(
                Icons.casino,
                size: 14,
                color: Colors.white,
              ),
              const SizedBox(width: 6),
              Text(
                "${game.targetscore}",
                style: const TextStyle(
                  color: Colors.red,
                  fontFamily: 'balatro',
                  fontSize: 26,
                  height: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            "Reward: \$${game.reward}",
            style: const TextStyle(
              color: Colors.amber,
              fontFamily: 'balatro',
              height: 1.5,
              fontSize: 18, // slightly smaller than score
            ),
          ),
        ],
      ),
    );
  }
}
