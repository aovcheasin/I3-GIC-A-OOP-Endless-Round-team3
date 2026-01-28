import 'package:flutter/material.dart';
import 'package:myproject/front/style/animated_stat_box.dart';

class Checker extends StatelessWidget {
  final int sum;
  final int mul;
  final String rule;

  const Checker({
    super.key,
    required this.sum,
    required this.mul,
    required this.rule,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 21, 26, 27),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            rule,
            style: const TextStyle(
              fontFamily: 'balatro',
              color: Colors.white,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedStatBox(
                value: sum,
                color: Colors.blue,
              ),

              const SizedBox(width: 8),

              const Text(
                'X',
                style: TextStyle(
                  fontFamily: 'balatro',
                  color: Colors.red,
                  fontSize: 20,
                ),
              ),

              const SizedBox(width: 8),

              AnimatedStatBox(
                value: mul,
                color: Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
