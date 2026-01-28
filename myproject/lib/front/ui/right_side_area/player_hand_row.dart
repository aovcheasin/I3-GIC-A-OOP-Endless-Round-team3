import 'package:flutter/material.dart';
import 'package:myproject/back/model/card.dart';
import 'package:myproject/back/model/hand.dart';
import 'package:myproject/front/ui/right_side_area/card_widget.dart';

class PlayerHandRow extends StatelessWidget {
  final List<Cardmodel> hand;
  final Hand handSelection;
  final Set<Cardmodel> outgoingCards;
  final Set<Cardmodel> incomingCards;
  final Set<Cardmodel> animatingPlayedCards;
  final bool isAnimatingDiscard;
  final Function(Cardmodel) onCardTap;

  const PlayerHandRow({
    super.key,
    required this.hand,
    required this.handSelection,
    required this.outgoingCards,
    required this.incomingCards,
    required this.animatingPlayedCards,
    required this.isAnimatingDiscard,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: hand.asMap().entries.map((entry) {
          int index = entry.key;
          Cardmodel card = entry.value;
          final isSelected = handSelection.select.contains(card);
          final isOutgoing = outgoingCards.contains(card);
          final isIncoming = incomingCards.contains(card);
          double translationY = 0;
          double translationX = 0;

          if (isOutgoing) {
            translationX = MediaQuery.of(context).size.width; // Slide out to right
            translationY = -50;
          } else if (isIncoming) {
            translationX = MediaQuery.of(context).size.width; // Start from right
          } else if (isSelected) {
            if (animatingPlayedCards.contains(card)) {
              final screenHeight = MediaQuery.of(context).size.height;
              // Calculate distance to center: TargetY (center) - CurrentY (hand center)
              translationY = (screenHeight / 2) - (screenHeight - 195);

              // calculate X translation to converge cards
              List<Cardmodel> selectedList = handSelection.select.toList();
              int selectionIndex = selectedList.indexOf(card);
              double cardWidth = 108.0;
              double currentX = (index - (hand.length - 1) / 2) * cardWidth;
              double targetX = (selectionIndex - (selectedList.length - 1) / 2) * cardWidth;
              translationX = targetX - currentX + 15; // +15 accounts for the layout offset difference
            } else {
              translationY = -50;
            }
          }

          return GestureDetector(
            onTap: () => onCardTap(card),
            child: AnimatedContainer(
              duration: Duration(
                milliseconds: animatingPlayedCards.contains(card) ? 300 : (isOutgoing || isIncoming ? 500 : 200),
              ),
              curve: Curves.easeInOut,
              transform: Matrix4.translationValues(translationX, translationY, 0),
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: CardWidget(card: card),
            ),
          );
        }).toList(),
      ),
    );
  }
}