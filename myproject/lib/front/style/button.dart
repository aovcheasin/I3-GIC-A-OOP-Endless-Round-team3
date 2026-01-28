
import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  final String text;
  final VoidCallback onPress;
  final double width;
  final double height;

  const AnimatedButton({
    super.key,
    required this.text,
    required this.onPress,
    required this.width,
    required this.height,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool press = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => press = true),
      onTapUp: (_) {
        setState(() => press = false);
        widget.onPress();
      },
      onTapCancel: () => setState(() => press = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: press ? Colors.blue.shade400 : Colors.blue.shade600,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            if (!press)
              BoxShadow(
                color: Colors.blue.withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        alignment: Alignment.center,
        child: AnimatedScale(
          scale: press ? 0.96 : 1,
          duration: const Duration(milliseconds: 150),
          child: Text(
            widget.text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'balatro',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}



class StatefulMenuButton extends StatefulWidget {
  final String text;
  final Color color;
  final VoidCallback onTap;

  const StatefulMenuButton({
    super.key,
    required this.text,
    required this.color,
    required this.onTap,
  });

  @override
  State<StatefulMenuButton> createState() => _StatefulMenuButtonState();
}

class _StatefulMenuButtonState extends State<StatefulMenuButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Handles the press-down state for the visual effect
      onTapDown: (_) {
        setState(() => _pressed = true);
      },
      // Executes the action and resets the state
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap(); // Execute the button's specific function
      },
      onTapCancel: () {
        setState(() => _pressed = false);
      },

      child: AnimatedScale(
        scale: _pressed ? 0.9 : 1.0, // Shrink on press
        duration: const Duration(milliseconds: 80),

        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black, width: 3),
          ),
          child: Text(
            widget.text,
            style: const TextStyle(
              fontFamily: 'Balatro',
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
