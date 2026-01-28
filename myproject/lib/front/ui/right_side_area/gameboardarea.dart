import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';
import 'package:myproject/front/ui/right_side_area/shadowcard.dart';
import 'package:myproject/back/model/perk.dart';
import 'package:myproject/front/ui/right_side_area/buyperk.dart';

class Gameboardarea extends StatelessWidget {
  final Balatro game;
  final List<Perk> perks;
  final Stream<Perk> perkStream;

  const Gameboardarea({super.key, required this.game, required this.perks, required this.perkStream});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(right: 30, top: 12.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 900,
                  height: 190,
                  child: Shadowcard(width: 100, height: 160),
                ),
                // FIX: Added onSell callback to call game.sellPerk
                Perkbuytactive(
                  perks: perks, 
                  perkStream: perkStream,
                  onSell: (perk) => game.sellPerk(perk),
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.only(right: 30, top: 600.0),
            child: Shadowcard(width: 900),
          ),
        ),
      ],
    );
  }
}