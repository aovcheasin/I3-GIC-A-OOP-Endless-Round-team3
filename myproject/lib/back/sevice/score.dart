import 'package:myproject/back/model/card.dart';
import 'package:myproject/back/sevice/evaluate.dart';

class ScoreValues {
  final int sum;
  final int mul;
  ScoreValues(this.sum, this.mul);
}

ScoreValues scoreHand(String hand) {
  switch (hand) {
    case "Straight Flush":
      return ScoreValues(100, 8);
    case "Four of a Kind":
      return ScoreValues(60, 7);
    case "Full House":
      return ScoreValues(40, 4);
    case "Flush":
      return ScoreValues(35, 4);
    case "Straight":
      return ScoreValues(30, 4);
    case "Three of a Kind":
      return ScoreValues(30, 3);
    case "Two Pair":
      return ScoreValues(20, 2);
    case "Pair":
      return ScoreValues(10, 2);
    default:
      return ScoreValues(5, 1);
  }
}

int playhand(List<Cardmodel> select) {
  String result = detectHand(select);
  ScoreValues score = scoreHand(result);

  return score.sum * score.mul;
}
