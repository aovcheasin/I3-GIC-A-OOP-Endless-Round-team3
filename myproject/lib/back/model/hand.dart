import 'package:myproject/back/model/card.dart';

class Hand {
  List<Cardmodel> select = [];
void selectcard(Cardmodel card) {
  if (select.contains(card)) {
    select.remove(card);
  } else {
    if (select.length < 5) {
      select.add(card);
    }
  }
}
}
