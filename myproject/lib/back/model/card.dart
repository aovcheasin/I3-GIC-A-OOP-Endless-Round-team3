enum Suit { heart, diamond, club, spade }

enum Rank {
  two,
  three,
  four,
  five,
  six,
  seven,
  eight,
  nine,
  ten,
  jack,
  queen,
  king,
  ace,
}

class Cardmodel {
  final Suit suit;
  final Rank rank;

  const Cardmodel(this.suit, this.rank);

  String get assetPath {
    final suitName = suit.name;
    final rankName = switch (rank) {
      Rank.two => '2',
      Rank.three => '3',
      Rank.four => '4',
      Rank.five => '5',
      Rank.six => '6',
      Rank.seven => '7',
      Rank.eight => '8',
      Rank.nine => '9',
      Rank.ten => '10',
      Rank.jack => 'jack',
      Rank.queen => 'queen',
      Rank.king => 'king',
      Rank.ace => 'ace',
    };

    return 'assets/tiles/$suitName/$rankName$suitName.png';
  }
}
