// ignore_for_file: unused_local_variable

import 'package:flutter/foundation.dart';
import 'package:myproject/back/model/card.dart';

int rankvalue(Rank rank) {
  switch (rank) {
    case Rank.ace:
      return 14;
    case Rank.king:
      return 13;
    case Rank.queen:
      return 12;
    case Rank.jack:
      return 11;
    case Rank.ten:
      return 10;
    case Rank.nine:
      return 9;
    case Rank.eight:
      return 8;
    case Rank.seven:
      return 7;
    case Rank.six:
      return 6;
    case Rank.five:
      return 5;
    case Rank.four:
      return 4;
    case Rank.three:
      return 3;
    case Rank.two:
      return 2;
  }
}

bool haspair(List<Cardmodel> hand) {
  Map<Rank, int> count = {};
  for (var card in hand) {
    // check rank  ?? 0 mean if not it 0 otherwise +1
    count[card.rank] = (count[card.rank] ?? 0) + 1;
  }
  return count.values.any((pair) => pair == 2);
}

bool twopair(List<Cardmodel> hand) {
  Map<Rank, int> count = {};
  int pair = 0;
  for (var card in hand) {
    count[card.rank] = (count[card.rank] ?? 0) + 1;
  }
  count.forEach((key, value) {
    if (value == 2) pair++;
  });

  return pair >= 2;
}

bool threeofkind(List<Cardmodel> hand) {
  Map<Rank, int> count = {};
  for (var card in hand) {
    count[card.rank] = (count[card.rank] ?? 0) + 1;
  }

  return count.values.any((value) => value == 3);
}

bool fourofkind(List<Cardmodel> hand) {
  Map<Rank, int> count = {};
  for (var card in hand) {
    count[card.rank] = (count[card.rank] ?? 0) + 1;
  }

  return count.values.any((value) => value == 4);
}

bool fullhouse(List<Cardmodel> hand) {
  Map<Rank, int> count = {};
  bool has3 = false;
  bool has2 = false;
  for (var card in hand) {
    count[card.rank] = (count[card.rank] ?? 0) + 1;
  }
  count.forEach((key, value) {
    if (value == 3) has3 = true;
    if (value == 2) has2 = true;
  });
  return has3 && has2;
}

bool flush(List<Cardmodel> hand) {
  if (hand.length < 5) return false;
  Suit suit = hand[0].suit;
  for (var card in hand) {
    if (card.suit != suit) return false;
  }

  return true;
}

bool straight(List<Cardmodel> hand) {
  if (hand.length < 5) return false;

  List<int> value = hand.map((c) => rankvalue(c.rank)).toList();
  value.sort();

  //check for normal straight
  bool normal = true;
  for (int i = 0; i < value.length - 1; i++) {
    if (value[i + 1] - value[i] != 1) {
      normal = false;
      break;
    }
  }

  // for special case that start with A
  bool special = false;
  List<int> speciallist = [2, 3, 4, 5, 14];
  if (listEquals(value, speciallist)) special = true;

  return normal || special;
}

bool straightflush(List<Cardmodel> hand) {
  return straight(hand) && flush(hand);
}


String detectHand(List<Cardmodel> hand) {
  if (straightflush(hand)) return "Straight Flush";
  if (fourofkind(hand)) return "Four of a Kind";
  if (fullhouse(hand)) return "Full House";
  if (flush(hand)) return "Flush";
  if (straight(hand)) return "Straight";
  if (threeofkind(hand)) return "Three of a Kind";
  if (twopair(hand)) return "Two Pair";
  if (haspair(hand)) return "Pair";
  return "High Card";
}
