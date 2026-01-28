import 'package:flutter/material.dart' show Colors, StatelessWidget, Widget;
import 'package:flutter/widgets.dart';

class BlindLabel extends StatelessWidget {
  final String text;

  const BlindLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF9B5A00),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black54, width: 2),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'balatro',
          color: Colors.white,
          fontSize: 25,
        ),
      ),
    );
  }
}
