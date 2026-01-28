import 'package:flutter/material.dart';

class GameAnimations {
  late AnimationController shopController;
  late Animation<Offset> shopSlideAnimation;

  late AnimationController exitAnimController;
  late Animation<Offset> slideLeftAnim;
  late Animation<Offset> slideRightAnim;
  late Animation<Offset> slideDownAnim;
  late Animation<Offset> slideUpAnim;

  GameAnimations(TickerProvider vsync) {
    shopController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 800),
    );
    shopSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: shopController,
      curve: Curves.easeOutQuart,
    ));

    exitAnimController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 800),
    );
    slideLeftAnim = Tween<Offset>(begin: Offset.zero, end: const Offset(-1.0, 0.0))
        .animate(CurvedAnimation(parent: exitAnimController, curve: Curves.easeInOut));
    slideRightAnim = Tween<Offset>(begin: Offset.zero, end: const Offset(1.0, 0.0))
        .animate(CurvedAnimation(parent: exitAnimController, curve: Curves.easeInOut));
    slideDownAnim = Tween<Offset>(begin: Offset.zero, end: const Offset(0.0, 1.0))
        .animate(CurvedAnimation(parent: exitAnimController, curve: Curves.easeInOut));
    slideUpAnim = Tween<Offset>(begin: Offset.zero, end: const Offset(0.0, -1.0))
        .animate(CurvedAnimation(parent: exitAnimController, curve: Curves.easeInOut));
  }

  void dispose() {
    shopController.dispose();
    exitAnimController.dispose();
  }
}