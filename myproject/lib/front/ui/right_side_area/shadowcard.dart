import 'package:flutter/material.dart';

class Shadowcard extends StatelessWidget {
  final double width;
  final double height;

  const Shadowcard({super.key, this.width = 900, this.height = 200});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
    );
  }
}
