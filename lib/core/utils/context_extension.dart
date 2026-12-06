import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  
  // You can even add easy shorthand percentage helpers
  double percentWidth(double percent) => screenWidth * (percent / 100);
  double percentHeight(double percent) => screenHeight * (percent / 100);

  /// Responsive font size based on screen width.
  /// Reference width is 360dp (common mobile baseline).
  /// Clamped between 0.85x and 1.25x so text doesn't get too small or too large.
  double responsiveFontSize(double baseSize) {
    final scale = screenWidth / 360;
    final clampedScale = scale.clamp(0.85, 1.25);
    return baseSize * clampedScale;
  }
}
