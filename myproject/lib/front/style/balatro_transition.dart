// balatro_transition.dart

import 'package:flutter/material.dart';

class BalatroTransition extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const BalatroTransition({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1600),
  });

  @override
  State<BalatroTransition> createState() => _BalatroTransitionState();
}

class _BalatroTransitionState extends State<BalatroTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // The transition automatically starts when this widget is added as an overlay
    _controller =
        AnimationController(vsync: this, duration: widget.duration)..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            double t = _controller.value;
            double progress;

            if (t <= 0.5) {
              progress = t * 2;
              progress = Curves.easeInOutCubic.transform(progress);
            } else {
              progress = (1.0 - t) * 2;
              progress = Curves.easeInCubic.transform(progress);
            }
            
            // Calculate shutter height (half screen + small overlap)
            double height = (constraints.maxHeight / 2) * progress + 2;

            return Stack(
              children: [
                // Top Shutter
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: height,
                  child: Container(
                    color: Colors.black,
                  ),
                ),
                // Bottom Shutter
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: height,
                  child: Container(
                    color: Colors.black,
                  ),
                ),
                // Loading Text
                if (progress > 0.9)
                  const Center(
                    child: Text(
                      "Loading...",
                      style: TextStyle(
                        fontFamily: 'balatro',
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}