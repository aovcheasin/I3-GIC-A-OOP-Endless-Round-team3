import 'package:flutter/material.dart';
import 'package:myproject/back/model/card.dart';
import 'package:myproject/front/ui/right_side_area/card_widget.dart';
import 'package:myproject/back/sevice/audio_manager.dart';

class PlayedCardRow extends StatefulWidget {
  final List<Cardmodel> playedCards;
  final Set<Cardmodel> exitingPlayedCards;
  final Cardmodel? activeScoringCard;
  final int activeScoreValue;

  const PlayedCardRow({
    super.key,
    required this.playedCards,
    required this.exitingPlayedCards,
    required this.activeScoringCard,
    required this.activeScoreValue,
  });

  @override
  State<PlayedCardRow> createState() => _PlayedCardRowState();
}

class _PlayedCardRowState extends State<PlayedCardRow> {
  @override
  void didUpdateWidget(covariant PlayedCardRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Play sound if the active scoring card has changed to a new card
    if (widget.activeScoringCard != oldWidget.activeScoringCard &&
        widget.activeScoringCard != null) {
      debugPrint('Card scored: ${widget.activeScoringCard?.rank} of ${widget.activeScoringCard?.suit}');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AudioManager.playSum();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.playedCards.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 150,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.playedCards.map((card) {
          bool isExiting = widget.exitingPlayedCards.contains(card);
          return AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeIn,
            transform: Matrix4.translationValues(
              isExiting ? MediaQuery.of(context).size.width : 0,
              0,
              0,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  CardWidget(card: card),
                  if (widget.activeScoringCard == card)
                    Positioned(
                      top: -40,
                      child: Text(
                        "+${widget.activeScoreValue}",
                        style: const TextStyle(
                          color: Color.fromARGB(255, 255, 255, 255),
                          fontFamily: 'balatro',
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              blurRadius: 2,
                              color: Colors.black,
                              offset: Offset(1, 1),
                            )
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}