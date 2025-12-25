import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaletteStorage {
  static const String _key = 'saved_palettes';

  //load all saved palettes from device storage
  static Future<List<Map<String, dynamic>>> loadPalettes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_key);

      if (jsonString == null) {
        return [];
      }

      final List decoded = jsonDecode(jsonString);
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      debugPrint('Error loading palettes: $e');
      return [];
    }
  }

  //save a new palette
  //colors are converted to ARGB hex for storage
  static Future<void> savePalette(
    String name,
    List<Color> colors,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final existing = await loadPalettes();

      final paletteData = {
        'name': name,
        'colors': colors
            .map((c) => c.toARGB32().toRadixString(16))
            .toList(),
      };

      existing.add(paletteData);

      await prefs.setString(_key, jsonEncode(existing));
    } catch (e) {
      debugPrint('Error saving palette: $e');
    }
  }
}
