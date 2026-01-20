import 'package:flutter/material.dart';

class AppColors {
  static const primaryColor = Color(0xFF6739B6);
  static const secondaryColor = Color(0xFF4A2A8A);
  static const tertiaryColor = Color(0xFF7D4BC7);
  static const whiteGreen = Color(0xFFF3E8FF); // Very light purple
  static const whiteBlue = Color(0xFFEDE9FE); // Light lavender
  static const whiteSandal = Color(0xFFF5F3FF); // Lightest violet
  static const whiteRed = Color(0xFFFAE8FF); // Light fuchsia
  static const primaryPink = Color(0xFFD946EF);
  static const backgroundColor = Color(0xFFF9FAFB);
  static const lightBlack = Color(0xFF1F2937);
  static const lightGrey = Color(0xFF9CA3AF);
  static const blueGrey = Color(0xFF6B7280);
  static const white = Color(0xFFFFFFFF);

  static const Gradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0, 1],
    colors: [
      secondaryColor,
      primaryColor,
    ],
  );
}

// --brand-red: #ed1164;
// --brand-blue: #7624d3;
// --brand-orange: #fa6400;
