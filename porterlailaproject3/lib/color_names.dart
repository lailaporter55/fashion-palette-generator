import 'package:flutter/material.dart';

String getColorName(Color color) {
  final hsl = HSLColor.fromColor(color);

  if (hsl.lightness < 0.15) return "Black";
  if (hsl.lightness > 0.85) return "White";

  final hue = hsl.hue;

  if (hue < 15 || hue >= 345) return "Red";
  if (hue < 45) return "Orange";
  if (hue < 70) return "Yellow";
  if (hue < 160) return "Green";
  if (hue < 200) return "Cyan";
  if (hue < 255) return "Blue";
  if (hue < 290) return "Purple";
  if (hue < 345) return "Pink";

  return "Color";
}
