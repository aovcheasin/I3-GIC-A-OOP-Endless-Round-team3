import 'package:flutter/material.dart';
import 'package:myproject/back/model/card.dart';

class CardWidget extends StatelessWidget {
  final Cardmodel card;
  final double width;
  final double height;

  const CardWidget({
    super.key,
    required this.card,
    this.width = 100,
    this.height = 160,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          card.assetPath,
          fit: BoxFit.fill,
          filterQuality: FilterQuality.none,
          errorBuilder: (context, error, stackTrace) {
            return Center(
              child: Text(
                '${card.rank.name}\n${card.suit.name}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 10, color: Colors.black),
              ),
            );
          },
        ),
      ),
    );
  }
}