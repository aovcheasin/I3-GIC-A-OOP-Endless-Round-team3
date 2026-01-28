import 'dart:math';
import 'package:myproject/back/model/card.dart';

class Deck {
  List<Cardmodel> card = [];

  Deck() {
    generatedeck();
    shuffle();
  }

  void generatedeck() {
    for (var s in Suit.values) {
      for (var r in Rank.values) {
        card.add(Cardmodel(s, r));
      }
    }
  }

  void shuffle([int? seed]) {
    card.shuffle(Random(seed));
  }

  Cardmodel draw() {
    // this draw is not draw the picture
    return card.removeLast();
  }
}
