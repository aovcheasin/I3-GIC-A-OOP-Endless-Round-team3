import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';
import 'package:myproject/front/ui/inside_left_bar/checker.dart';
import 'package:myproject/front/ui/inside_left_bar/header.dart';
import 'package:myproject/front/ui/inside_left_bar/roundscore.dart';
import 'package:myproject/front/ui/inside_left_bar/scoresection.dart';

class Leftbox extends StatelessWidget {
  final Balatro game;

  const Leftbox({super.key, required this.game});

  Widget builddivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Divider(color: Colors.white70, height: 1, thickness: 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 44, 43, 43),
        border: Border.all(color: Colors.red, width: 3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const BlindLabel(text: "BLIND"),
          const SizedBox(height: 8),
          ScoreSection(game: game),
          const SizedBox(height: 16),
          Roundscore(score: game.score),
          const SizedBox(height: 9),
          Checker(sum: game.sum, mul: game.mul, rule: game.rule),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
