import 'dart:async';
import 'package:flutter/material.dart';

class AnimatedStreamBounce<T> extends StatefulWidget {
  final Stream<T> stream;
  final T matchValue;
  final Widget child;

  const AnimatedStreamBounce({
    super.key,
    required this.stream,
    required this.matchValue,
    required this.child,
  });

  @override
  State<AnimatedStreamBounce<T>> createState() => _AnimatedStreamBounceState<T>();
}

class _AnimatedStreamBounceState<T> extends State<AnimatedStreamBounce<T>> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  StreamSubscription<T>? _subscription;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _subscribe();
  }

  void _subscribe() {
    _subscription = widget.stream.listen((value) {
      if (value == widget.matchValue) {
        _controller.forward(from: 0.0);
      }
    });
  }

  @override
  void didUpdateWidget(AnimatedStreamBounce<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.stream != oldWidget.stream || widget.matchValue != oldWidget.matchValue) {
      _subscription?.cancel();
      _subscribe();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: widget.child,
    );
  }
}