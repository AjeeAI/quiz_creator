import 'package:flutter/material.dart';

/// Fixed accent colors per question type.
/// These are semantic constants — not theme-dependent.
/// They remain consistent across Author and Kiosk themes.
class QuestionTypeColors {
  QuestionTypeColors._();

  static const Color mcq      = Color(0xFF1565C0); // Blue
  static const Color matching = Color(0xFF6A1B9A); // Purple
  static const Color hotspot  = Color(0xFF00695C); // Teal
  static const Color sequence = Color(0xFFE65100); // Amber

  /// Returns the accent color for the given question [type] string.
  static Color forType(String type) {
    return switch (type) {
      'mcq'      => mcq,
      'matching' => matching,
      'hotspot'  => hotspot,
      'sequence' => sequence,
      _          => Colors.grey,
    };
  }
}
