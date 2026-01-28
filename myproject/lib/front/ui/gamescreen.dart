import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myproject/game/balatro.dart';
import 'package:myproject/back/model/card.dart';
import 'package:myproject/back/model/deck.dart';
import 'package:myproject/back/model/hand.dart';
import 'package:myproject/back/sevice/evaluate.dart';
import 'package:myproject/front/ui/inside_left_bar/leftbox.dart';
import 'package:myproject/front/ui/inside_left_bar/handinfo.dart';
import 'package:myproject/front/ui/inside_left_bar/gamestats.dart';
import 'package:myproject/front/ui/inside_left_bar/option_button.dart';
import 'package:myproject/front/ui/right_side_area/gameboardarea.dart';
import 'package:myproject/front/ui/right_side_area/controlui.dart';
import 'package:myproject/front/ui/right_side_area/played_card_row.dart';
import 'package:myproject/front/ui/right_side_area/player_hand_row.dart';
import 'package:myproject/front/style/game_animations.dart';
import 'package:myproject/front/ui/right_side_area/shop.dart';
import 'package:myproject/front/ui/right_side_area/shadowcard.dart';
import 'package:myproject/back/model/perk.dart';
import 'package:myproject/back/sevice/audio_manager.dart';
import 'package:myproject/front/ui/game_over_overlay.dart';

class GameScreen extends StatefulWidget {
  final Balatro game;
  const GameScreen({super.key, required this.game});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  // Game State
  late Deck deck;
  List<Cardmodel> hand = [];
  Hand handSelection = Hand();
  List<Cardmodel> playedCards = [];
  Set<Cardmodel> exitingPlayedCards = {};

  // Animation State
  late GameAnimations _animations;
  bool isAnimatingPlay = false;
  bool isAnimatingDiscard = false;
  Set<Cardmodel> animatingPlayedCards = {};
  Set<Cardmodel> outgoingCards = {};
  Set<Cardmodel> incomingCards = {};

  // Scoring & UI State
  Cardmodel? activeScoringCard;
  int activeScoreValue = 0;
  bool _showShop = false;
  bool _gameOver = false;
  final StreamController<Perk> _perkTriggerController = StreamController<Perk>.broadcast();


  

  @override
  void initState() {
    super.initState();
    deck = Deck(); // Creates and shuffles the deck
    _animations = GameAnimations(this);
    widget.game.onPerkTriggered = (perk) {
      _perkTriggerController.add(perk);
    };
    widget.game.onPerkChanged = () {
      if (mounted) setState(() {});
    };
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _drawCardsToFull(initialDelay: 500);
    });
  }

  @override
  void dispose() {
    _perkTriggerController.close();
    _animations.dispose();
    super.dispose();
  }

  void _startNewGame() {
    widget.game.resetGame();
    setState(() {
      _gameOver = false;
      deck = Deck();
      hand.clear();
      playedCards.clear();
      handSelection.select.clear();
      outgoingCards.clear();
      incomingCards.clear();
      activeScoringCard = null;
      activeScoreValue = 0;
      exitingPlayedCards.clear();
      _showShop = false;
    });
    _drawCardsToFull(initialDelay: 500);
  }

  void _playHand() async {
    AudioManager.playButton();
    if (handSelection.select.isEmpty || isAnimatingPlay || isAnimatingDiscard || widget.game.hands <= 0) return;
    
    setState(() {
      isAnimatingPlay = true;
      widget.game.hands--;
    });
    
    List<Cardmodel> selected = List.from(handSelection.select);
    
    // Animate cards flying up one by one
    for (var card in selected) {
      if (!mounted) return;
      AudioManager.playCard();
      setState(() {
        animatingPlayedCards.add(card);
      });
      await Future.delayed(const Duration(milliseconds: 150));
    }

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;

    setState(() {
      playedCards = selected;
      hand.removeWhere((card) => handSelection.select.contains(card));
      handSelection.select.clear();
      animatingPlayedCards.clear();
    });

    widget.game.initHand(playedCards);
    setState(() {}); // Update UI for Rule and Base Score
    await Future.delayed(const Duration(milliseconds: 800));




    // Animate cards in one by one
    for (var card in playedCards) {
      if (!mounted) return;
      
      // 1. Show Base Score
      int cardChips = rankvalue(card.rank);
      int cardMult = 0;

      // Apply base score to game state immediately for visual sequence
      widget.game.applyScore(cardChips, cardMult);

      setState(() {
        activeScoringCard = card;
        activeScoreValue = cardChips;
      });
      await Future.delayed(const Duration(milliseconds: 600));

      // 2. Apply Perks sequentially with animation
      for (var perk in widget.game.perks) {
        int pChips = perk.getBonusChipsForCard(card);
        int pMult = perk.getBonusMultiplierForCard(card);

        if (pChips > 0 || pMult > 0) {
          widget.game.triggerPerk(perk);
          
          if (pChips > 0) AudioManager.playSum();
          if (pMult > 0) AudioManager.playMul();

          // Apply perk bonus to game state
          widget.game.applyScore(pChips, pMult);

          cardChips += pChips;
          cardMult += pMult;
          setState(() {
            activeScoreValue = cardChips;
          });
          await Future.delayed(const Duration(milliseconds: 500));
        }
      }

      // 3. Commit score to game state (handling retriggers sequentially)
      int triggers = 1;
      List<Perk> retriggerPerks = [];
      for (var perk in widget.game.perks) {
        if (perk.retriggerCardCount > 0) {
          triggers += perk.retriggerCardCount;
          retriggerPerks.add(perk);
        }
      }

      // Start from 1 because the first trigger (0) was handled incrementally above
      for (int i = 1; i < triggers; i++) {
        // Animate retrigger perks
        for (var p in retriggerPerks) {
          widget.game.triggerPerk(p);
        }
        await Future.delayed(const Duration(milliseconds: 300));
        
        widget.game.applyScore(cardChips, cardMult);
        if (cardChips > 0) AudioManager.playSum();
        if (cardMult > 0) AudioManager.playMul();
        setState(() {}); // Update global score UI
        await Future.delayed(const Duration(milliseconds: 400));
      }
    }
    setState(() { activeScoringCard = null; });
    widget.game.endHand();
    setState(() {});

    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    // Animate cards out one by one
    for (var card in playedCards) {
      if (!mounted) return;
      setState(() {
        exitingPlayedCards.add(card);
      });
      await Future.delayed(const Duration(milliseconds: 150));
    }
    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;

    setState(() {
      playedCards.clear();
      exitingPlayedCards.clear();
    });

    if (widget.game.roundclear) {
      AudioManager.win();
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return;
      if (!mounted) return;
      setState(() {
        _showShop = true;
        isAnimatingPlay = false;
      });
      _animations.shopController.forward();
      return;
    }

    if (widget.game.hands == 0) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return;
      setState(() {
        _gameOver = true;
        isAnimatingPlay = false;
      });
      return;
    }



    // Draw new cards one by one
    while (hand.length < widget.game.maxHandSize && deck.card.isNotEmpty) {
      if (!mounted) return;
      Cardmodel newCard = deck.draw();
      AudioManager.drawCard();
      setState(() {
        int index = hand.indexWhere((c) => rankvalue(newCard.rank) > rankvalue(c.rank));
        if (index == -1) index = hand.length;
        hand.insert(index, newCard);
        incomingCards.add(newCard);
      });

      await Future.delayed(const Duration(milliseconds: 50));
      if (!mounted) return;
      setState(() {
        incomingCards.remove(newCard);
      });
      await Future.delayed(const Duration(milliseconds: 200));
    }

    setState(() {
      isAnimatingPlay = false;
    });
  }



  // discard
  void _discardHand() async {
    AudioManager.playButton();
    if (handSelection.select.isEmpty || isAnimatingDiscard || isAnimatingPlay || widget.game.discards <= 0) return;
    
    setState(() {
      isAnimatingDiscard = true;
      widget.game.discards--;
    });

    List<Cardmodel> toDiscard = List.from(handSelection.select);

    // Animate cards out one by one
    for (var card in toDiscard) {
      if (!mounted) return;
      setState(() {
        outgoingCards.add(card);
      });
      await Future.delayed(const Duration(milliseconds: 200));
    }

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;

    setState(() {
      hand.removeWhere((card) => toDiscard.contains(card));
      handSelection.select.clear();
      outgoingCards.clear();
    });

    // Draw new cards one by one
    while (hand.length < widget.game.maxHandSize && deck.card.isNotEmpty) {
      if (!mounted) return;
      Cardmodel newCard = deck.draw();
      AudioManager.drawCard();
      setState(() {
        int index = hand.indexWhere((c) => rankvalue(newCard.rank) > rankvalue(c.rank));
        if (index == -1) index = hand.length;
        hand.insert(index, newCard);
        incomingCards.add(newCard); // Start off-screen
      });
      
      // Small delay to allow layout to place the card off-screen before animating in
      await Future.delayed(const Duration(milliseconds: 50));
      
      if (!mounted) return;
      setState(() {
        incomingCards.remove(newCard); // Animate in
      });
      
      await Future.delayed(const Duration(milliseconds: 200));
    }

    setState(() {
      isAnimatingDiscard = false;
    });
  }

  void _startNextRound() async {
    AudioManager.playButton();
    await _animations.shopController.reverse();
    if (!mounted) return;

    widget.game.startNextRound();
    setState(() {
      _showShop = false;
      hand.clear();
      handSelection.select.clear();
      deck = Deck();
      outgoingCards.clear();
      incomingCards.clear();
    });

    _drawCardsToFull(initialDelay: 500);
  }

  Future<void> _drawCardsToFull({int initialDelay = 0}) async {
    if (initialDelay > 0) {
      await Future.delayed(Duration(milliseconds: initialDelay));
    }

    while (hand.length < widget.game.maxHandSize && deck.card.isNotEmpty) {
      if (!mounted) return;
      Cardmodel newCard = deck.draw();
      AudioManager.drawCard();
      setState(() {
        int index = hand.indexWhere((c) => rankvalue(newCard.rank) > rankvalue(c.rank));
        if (index == -1) index = hand.length;
        hand.insert(index, newCard);
        incomingCards.add(newCard);
      });

      await Future.delayed(const Duration(milliseconds: 50));
      if (!mounted) return;
      setState(() {
        incomingCards.remove(newCard);
      });
      await Future.delayed(const Duration(milliseconds: 200));
    }
  }









  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/ingame.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Row(
              children: [
                // Left Sidebar Container
                SlideTransition(
                  position: _animations.slideLeftAnim,
                  child: SizedBox(
                    width: 350,
                    child: Stack(
                      clipBehavior: Clip.none, // Vital for peeking cards
                      children: [
                        // The actual sidebar content
                        Leftbox(game: widget.game),
                        Positioned(
                          top: 500,
                          left: 10,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Handinfo(width: 320, height: 150),
                              const SizedBox(height: 10),
                              OptionButton(game: widget.game, width: 320, height: 150),
                              const SizedBox(height: 10),
                              GameStats(game: widget.game),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Right Side
                Expanded(
                  child: SlideTransition(
                    position: _animations.slideRightAnim,
                    child: Gameboardarea(
                      key: ValueKey("${widget.game.perks.length}_${widget.game.perks.map((e) => e.id).join(',')}"),
                      game: widget.game, 
                      perks: List.from(widget.game.perks), 
                      perkStream: _perkTriggerController.stream
                    ),
                  ),
                ),
              ],
            ),
            if (playedCards.isNotEmpty)
              Positioned(
                top: 0,
                bottom: 0,
                left: 350,
                right: 0,
                child: SlideTransition(
                  position: _animations.slideUpAnim,
                  child: Center(
                    child: PlayedCardRow(
                      playedCards: playedCards,
                      exitingPlayedCards: exitingPlayedCards,
                      activeScoringCard: activeScoringCard,
                      activeScoreValue: activeScoreValue,
                    ),
                  ),
                ),
              ),
            // Display the player's hand at the bottom
            if (!_showShop)
              Positioned(
                bottom: 0, 
                left: 320,
                right: 0,
                child: SlideTransition(
                  position: _animations.slideDownAnim,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 120),
                    child: PlayerHandRow(
                      hand: hand,
                      handSelection: handSelection,
                      outgoingCards: outgoingCards,
                      incomingCards: incomingCards,
                      animatingPlayedCards: animatingPlayedCards,
                      isAnimatingDiscard: isAnimatingDiscard,
                      onCardTap: (card) {
                        if (isAnimatingPlay || isAnimatingDiscard) return;
                        AudioManager.selectCard();
                        setState(() {
                          handSelection.selectcard(card);
                        });
                      },
                    ),
                  ),
                ),
              ),
            if (!_showShop)
              SlideTransition(
                position: _animations.slideDownAnim,
                child: SizedBox.expand(
                  child: Stack(
                    children: [
                      ControlUI(game: widget.game, onPlay: _playHand, onDiscard: _discardHand),
                    ],
                  ),
                ),
              ),
            if (_showShop)
              SlideTransition(
                position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(CurvedAnimation(
                  parent: _animations.shopController,
                  curve: Curves.easeInOut,
                )),
                child: Shop(
                  onNextRound: _startNextRound,
                  onRecall: () {
                    AudioManager.playButton();
                    setState(() {
                      widget.game.recallShop();
                    });
                  },
                  onBuy: (perk) {
                    if (widget.game.money >= perk.price && widget.game.perks.length < widget.game.maxPerks) {
                      AudioManager.coin();
                      setState(() {
                        widget.game.money -= perk.price;
                        widget.game.addPerk(perk);
                      });
                      return true;
                    }
                    AudioManager.playCancel();
                    return false;
                  },
                  totalMoney: widget.game.money,
                  perkCount: widget.game.perks.length,
                  maxPerks: widget.game.maxPerks,
                ),
              ),
            if (_gameOver)
              GameOverOverlay(
                onNewGame: () {
                  AudioManager.playButton();
                  _startNewGame();
                },
                onQuit: () {
                  AudioManager.playButton();
                  widget.game.returnToMenu();
                },
              ),
          ],
        ),
      ),
    );
  }
}
