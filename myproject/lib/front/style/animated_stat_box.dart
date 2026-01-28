import 'package:flutter/material.dart';

class AnimatedStatBox extends StatefulWidget {
  final int value;
  final Color color;
  final double width;
  final double height;
  final TextStyle? textStyle;
  final BoxBorder? border;
  final BorderRadius? borderRadius;

  const AnimatedStatBox({
    super.key,
    required this.value,
    required this.color,
    this.width = 130,
    this.height = 70,
    this.textStyle,
    this.border,
    this.borderRadius,
  });

  @override
  State<AnimatedStatBox> createState() => _AnimatedStatBoxState();
}

class _AnimatedStatBoxState extends State<AnimatedStatBox> with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _countController;
  late Animation<double> _scale;
  late Animation<int> _count;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _countController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));

    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 50),
    ]).animate(
        CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut));

    _count = IntTween(begin: widget.value, end: widget.value)
        .animate(_countController);
  }

  @override
  void didUpdateWidget(AnimatedStatBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _scaleController.forward(from: 0);
      _count = IntTween(begin: _count.value, end: widget.value).animate(
          CurvedAnimation(parent: _countController, curve: Curves.easeOut));
      _countController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _countController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
        width: widget.width,
        height: widget.height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
          border: widget.border,
        ),
        child: AnimatedBuilder(
          animation: _countController,
          builder: (context, child) => Text(
            '${_count.value}',
            style: widget.textStyle ?? const TextStyle(
              fontFamily: 'balatro',
              color: Colors.white,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}