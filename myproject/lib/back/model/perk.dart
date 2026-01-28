import 'dart:math';
import 'package:myproject/back/model/card.dart';

abstract class Perk {
  final String id;
  final String name;
  final String description;
  final int price;
  
  const Perk({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  String get asset => 'assets/tiles/perk/$id.png';

  int getBonusChipsForCard(Cardmodel card) => 0;

  int getBonusMultiplierForCard(Cardmodel card) => 0;

  int getBonusChipsForHand(String handType) => 0;

  int getBonusMultiplierForHand(String handType) => 0;

  int get extraHands => 0;

  int get extraDiscards => 0;

  int get extraHandSize => 0;

  /// Returns the number of times the hand scoring should be repeated.
  int get retriggerHandCount => 0;

  /// Returns the number of times each card scoring should be repeated.
  int get retriggerCardCount => 0;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Perk && id == other.id;

  @override
  int get hashCode => id.hashCode;

  static List<Perk> get allPerks => [
        const P1(),
        const P2(),
        const P3(),
        const P4(),
        const P5(),
        const P6(),
        const P7(),
        const P8(),
        const P9(),
        const P10(),
        const P11(),
        const P12(),
        const P13(),
        const P14(),
        const P15(),
        const P16(),
        const P17(),
        const P18(),
        const P19(),
        const P20(),
        const P21(),
        const P22(),
        const P23(),
        const P24(),
      ];
}

// Perk that adds +30 chips if the played hand is a Pair.
class P1 extends Perk {
  const P1()
      : super(
          id: 'perk1',
          name: 'Pair Power',
          description: '+30 Chips for Pairs',
          price: 5,
        );

  @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'Pair') {
      return 30;
    }
    return 0;
  }
}

// Perk that gives +2 multiplier for each Heart card played.
class P2 extends Perk {
  const P2()
      : super(
          id: 'perk2',
          name: 'Heartfelt',
          description: '+2 Multiplier for each Heart played',
          price: 5,
        );

  @override
  int getBonusMultiplierForCard(Cardmodel card) {
    if (card.suit == Suit.heart) {
      return 2;
    }
    return 0;
  }
}

// Perk that grants one extra discard per round.
class P3 extends Perk {
  const P3()
      : super(
          id: 'perk3',
          name: 'Second Chance',
          description: '+1 Discard per round',
          price: 10,
        );

  @override
  int get extraDiscards => 1;
}

// perk give 30 chips per hand
class P4 extends Perk {
  const P4()
      : super(
          id: 'perk4',
          name: 'Hand Bonus',
          description: '+30 Chips per hand',
          price: 5,
        );

  @override
  int getBonusChipsForHand(String handType) {
    return 30;
  }
}

// perk that double each card
class P5 extends Perk {
  const P5()
      : super(
        id: 'perk5',
        name: 'Card Doubler',
        description: 'Double each card',
        price: 50,
      );

  @override
  int getBonusMultiplierForCard(Cardmodel card) {
    return 2;
  }
}

// perk that repeat each played hand
class P6 extends Perk {
  const P6()
      : super(
    id: 'perk6',
    name: 'Hand Repeater',
    description: 'multiply each hand by 2',
    price: 50,
  );

  @override
  int getBonusMultiplierForHand(String handType) {
    return 2;
  }
}

// perk give 5 extra multiplier
class P7 extends Perk {
  const P7()
      : super(
    id: 'perk7',
    name: 'Multiplier Boost',
    description: '+5 Multiplier',
    price: 100,
  );

  @override
  int getBonusMultiplierForCard(Cardmodel card) {
    return 5;
  }
}

// perk give 50 bonus for straight hand
class P8 extends Perk {
  const P8()
      : super(
    id: 'perk8',
    name: 'Straight Shooter',
    description: '+60 Chips for a Straight',
    price: 10,
  );

  @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'Straight') {
      return 60;
    }
    return 0;
  }
}

// perk give double chips for face cards
class P9 extends Perk {
  const P9()
      : super(
    id: 'perk9',
    name: 'Face Card Double',
    description: '+20 Chips for Face Cards',
    price: 5,
  );

  @override
  int getBonusChipsForCard(Cardmodel card) {
    if (card.rank == Rank.jack ||
        card.rank == Rank.queen ||
        card.rank == Rank.king) {
      return 20;
    }
    return 0;
  }
}

// perk give double chips for clubs
class P10 extends Perk {
  const P10()
      : super(
        id: 'perk10',
    name: 'Club Double',
    description: '+20 Chips for Clubs',
    price: 5,
  );

  @override
  int getBonusChipsForCard(Cardmodel card) {
    if (card.suit == Suit.club) {
      return 20;
    }
    return 0;
  }
}

// perk give double chips for diamonds
class P11 extends Perk {
  const P11()
      : super(
    id: 'perk11',
    name: 'Diamond Double',
    description: '+20 Chips for Diamonds',
    price: 5,
    );

  @override
  int getBonusChipsForCard(Cardmodel card) {
    if (card.suit == Suit.diamond) {
      return 20;
    }
    return 0;
    }
}

// perk give double chips for spades
class P12 extends Perk {
  const P12()
      : super(
    id: 'perk12',
    name: 'Spade Double',
    description: '+10 Chips for Spades',
    price: 5,
  );

  @override
  int getBonusChipsForCard(Cardmodel card) {
    if (card.suit == Suit.spade) {
      return 20;
    }
    return 0;
  }
}

// perk give extra hand size
class P13 extends Perk {
  const P13()
      : super(
        id: 'perk13',
    name: 'Extra Hand Size',
    description: '+1 Hand Size',
    price: 15,
    );

  @override
  int get extraHandSize => 1;
}

// perk give double chips for aces
class P14 extends Perk {
  const P14()
      : super(
    id: 'perk14',
    name: 'Ace Double',
    description: '+2 Chips for Aces',
    price: 5,
  );

  @override
  int getBonusChipsForCard(Cardmodel card) {
    if (card.rank == Rank.ace) {
      return 20;
    }
    return 0;
  }
}

// perk give double chips for pairs
class P15 extends Perk {
  const P15()
      : super(
    id: 'perk15',
    name: 'Pair Double',
    description: '+20 Chips for Pairs',
    price: 5,
  );
  @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'Pair') {
      return 20;
    }
    return 0;
  }
}

// perk give double chips for flush
class P16 extends Perk {
  const P16()
      : super(
    id: 'perk16',
    name: 'Flush Double',
    description: '+2 Chips for Flushes',
    price: 5,
  );

  @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'Flush') {
      return 2;
    }
    return 0;
  }
}

//perk give double chips for full house
class P17 extends Perk {
  const P17()
      : super(
      id: 'perk17',
    name: 'Full House Double',
    description: '+2 Chips for Full Houses',
    price: 5,
  );

  @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'Full House') {
      return 2;
    }
    return 0;
  }
}
//perk give double chips for four of a kind
class P18 extends Perk {
  const P18()
      : super(
      id: 'perk18',
    name: 'Four of a Kind Double',
    description: '+2 Chips for Four of a Kinds',
    price: 5,
    );
    @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'Four of a Kind') {
      return 2;
    }
    return 0;
  }
}

// perk that retriggers the hand scoring once
class P19 extends Perk {
  const P19()
      : super(
          id: 'perk19',
          name: 'Echo Chamber',
          description: 'Retrigger hand scoring 1 time',
          price: 20,
        );

  @override
  int get retriggerHandCount => 1;
}

// perk that retriggers each card scoring once
class P20 extends Perk {
  const P20()
      : super(
          id: 'perk20',
          name: 'Double Take',
          description: 'Retrigger each card scoring 1 time',
          price: 20,
        );

  @override
  int get retriggerCardCount => 1;
}

// perk that gives a random multiplier between 1 and 5 for each card
class P21 extends Perk {
  const P21()
      : super(
          id: 'perk21',
          name: 'Gambler\'s Dice',
          description: 'Random +1 to +5 Multiplier per card',
          price: 15,
        );

  @override
  int getBonusMultiplierForCard(Cardmodel card) {
    return Random().nextInt(5) + 1;
  }
}

// perk that gives +100 chips if hand is High Card (encourages bad hands)
class P22 extends Perk {
  const P22()
      : super(
          id: 'perk22',
          name: 'Stone Joker',
          description: '+100 Chips for High Card',
          price: 30,
        );

  @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'High Card') {
      return 100;
    }
    return 0;
  }
}

// perk give extra hands per round
class P23 extends Perk {
  const P23()
      : super(
          id: 'perk23',
          name: 'Marathon',
          description: '+1 Hand per round',
          price: 10,
        );

  @override
  int get extraHands => 1;
}

// perk give bonus chips for two pair
class P24 extends Perk {
  const P24()
      : super(
          id: 'perk24',
          name: 'Double Duo',
          description: '+40 Chips for Two Pair',
          price: 5,
        );

  @override
  int getBonusChipsForHand(String handType) {
    if (handType == 'Two Pair') {
      return 40;
    }
    return 0;
  }
}