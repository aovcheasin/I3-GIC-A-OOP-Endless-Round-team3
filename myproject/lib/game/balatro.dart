import 'package:flame/camera.dart';
import 'package:flame/game.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:myproject/back/model/card.dart';
import 'package:myproject/back/sevice/evaluate.dart';
import 'package:myproject/back/sevice/score.dart';
import 'package:myproject/back/model/perk.dart';
import 'package:myproject/back/sevice/audio_manager.dart';

class Balatro extends FlameGame {
  static const transitionDuration = Duration(milliseconds: 1600);

  bool gameStarted = false;

  // GAME STATE
  int targetscore = 450;
  int reward = 8;
  int score = 0;
  int money = 0;
  int sum = 0;
  int mul = 0;
  String rule = "No Rule";

  int hands = 4;
  int discards = 3;
  int round = 1;
  int bossround = 5;
  int maxHandSize = 8;
  int maxPerks = 6;

  bool roundclear = false;

  List<Cardmodel> hand = [];
  List<Perk> perks = [];
  Function(Perk)? onPerkTriggered;
  Function()? onPerkChanged;

    @override
    Future<void> onLoad() async {
      camera.viewport = FixedResolutionViewport(
        resolution: Vector2(1280, 720),
      );
      await AudioManager.init();
    }

    @override
    void onMount() {
      super.onMount();
      AudioManager.playBgm();
    }

  void startGame() {
    resetGame();
    overlays.add('transition');

    // Swap screens halfway through the transition (when screen is black)
    Future.delayed(Duration(milliseconds: transitionDuration.inMilliseconds ~/ 2), () {
      gameStarted = true;
      overlays
        ..remove('menu')
        ..add('gamescreen');
    });

    // Remove transition overlay after full duration
    Future.delayed(transitionDuration, () {
      overlays.remove('transition');
    });
  }

  Future<void> returnToMenu() async {
    gameStarted = false;
    overlays
      ..remove('gamescreen')
      ..add('menu');
  }

  void initHand(List<Cardmodel> playedCards) {
    rule = detectHand(playedCards);
    ScoreValues base = scoreHand(rule);
    sum = base.sum;
    mul = base.mul;

    // Apply Hand Retriggers 
    int handTriggers = 1;
    for (var perk in perks) {
      if (perk.retriggerHandCount > 0) {
        handTriggers += perk.retriggerHandCount;
        onPerkTriggered?.call(perk);
      }
    }
    sum *= handTriggers;
    mul *= handTriggers;

    // Apply Perk Effects on Hand Start (Chips and Mult for specific hands)
    for (var perk in perks) {
      int bonusChips = perk.getBonusChipsForHand(rule);
      int bonusMult = perk.getBonusMultiplierForHand(rule);
      if (bonusChips > 0 || bonusMult > 0) {
        sum += bonusChips;
        mul += bonusMult;
        onPerkTriggered?.call(perk);
      }
    }
  }

  void triggerPerk(Perk perk) {
    onPerkTriggered?.call(perk);
  }

  void applyScore(int cardChips, int cardMult) {
    sum += cardChips;
    mul += cardMult;
  }

  void endHand() {
    score += sum * mul;
    checktarget();
  }
  
  void checktarget() {
    if(score >= targetscore && !roundclear){
      roundclear = true;
      onroundclear();
    }
  }
  
  void onroundclear() {
    money += reward;
    int nextRound = round + 1;
    if (nextRound % 5 == 0) {
      targetscore += 1000;
      bossround += 5;
    }
    else if(nextRound % 10 == 0){
      targetscore += 50000;
    } 
    else {
      if (round >= 5) {
        targetscore += 2000;
      }
      else if(round >= 10){
      targetscore += 10000;
      } 
      else if(round >= 15){
      targetscore += 20000;
      } 
      else {
        targetscore += 200;
      }
    }
  }

  void resetGame() {
    targetscore = 450;
    reward = 5;
    score = 0;
    money = 0;
    sum = 0;
    mul = 0;
    rule = "No Rule";
    hands = 4;
    discards = 3;
    round = 1;
    maxHandSize = 8;
    roundclear = false;
    perks.clear();
  }

  void startNextRound() {
    round++;
    score = 0;
    sum = 0;
    mul = 0;
    hands = 4;
    discards = 3;

    // Apply Persistent Perk Stats (Hands, Discards, Hand Size)
    int extraHands = 0;
    int extraDiscards = 0;
    int extraHandSize = 0;

    for (var perk in perks) {
      extraHands += perk.extraHands;
      extraDiscards += perk.extraDiscards;
      extraHandSize += perk.extraHandSize;
    }

    hands += extraHands;
    discards += extraDiscards;
    maxHandSize = 8 + extraHandSize;

    roundclear = false;
    rule = "No Rule";
  }

  void recallShop() {
    if (money >= 2) {
      money -= 2;
    }
  }

  void addPerk(Perk perk) {
    perks.add(perk);
    onPerkChanged?.call();
  }

  int sell = 5;
  void sellPerk(Perk perk) {
    // perks.remove uses your custom operator == to find the matching perk
    if (perks.remove(perk)) {
      money += sell;
      onPerkChanged?.call();
    }
  }
  
    Future<void> saveGame() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('targetscore', targetscore);
    await prefs.setInt('reward', reward);
    await prefs.setInt('score', score);
    await prefs.setInt('money', money);
    await prefs.setInt('round', round);
    await prefs.setInt('hands', hands);
    await prefs.setInt('discards', discards);
  }



  Future<void> loadgamesave() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('round')) {
      targetscore = prefs.getInt('targetscore') ?? 450;
      reward = prefs.getInt('reward') ?? 8;
      score = prefs.getInt('score') ?? 0;
      money = prefs.getInt('money') ?? 0;
      round = prefs.getInt('round') ?? 1;
      hands = prefs.getInt('hands') ?? 4;
      discards = prefs.getInt('discards') ?? 3;
      
      // Fix crash if loading a game where player had already lost
      if (hands <= 0) hands = 4;

      onPerkChanged?.call();

      overlays.add('transition');

      // Swap screens halfway through the transition (when screen is black)
      Future.delayed(Duration(milliseconds: Balatro.transitionDuration.inMilliseconds ~/ 2), () {
        gameStarted = true;
        overlays
          ..remove('menu')
          ..add('gamescreen');
      });

      // Remove transition overlay after full duration
      Future.delayed(Balatro.transitionDuration, () {
        overlays.remove('transition');
      });
    } else {
      // ignore: avoid_print
      print('No save file found to load.');
    }
  }


}