import 'package:flutter/material.dart';

/// Comprehensive text direction helper for bidirectional UGC (User Generated Content)
/// Automatically detects Right-to-Left (Persian, Pashto, Arabic, Urdu, Hebrew)
/// vs Left-to-Right (English, Latin, etc.)
class TextDirectionHelper {
  TextDirectionHelper._();

  /// Returns true if the first strong directional character in [text] is RTL.
  static bool isRtl(String? text) {
    if (text == null || text.trim().isEmpty) return false;
    for (final rune in text.runes) {
      // Skip numbers, spaces, ASCII punctuation, emojis, and symbols
      if (rune <= 0x0040 ||
          (rune >= 0x005B && rune <= 0x0060) ||
          (rune >= 0x007B && rune <= 0x00BF) ||
          (rune >= 0x2000 && rune <= 0x2BFF) ||
          (rune >= 0x1F000 && rune <= 0x1FAFF)) {
        continue;
      }

      // Check RTL Unicode blocks:
      // Hebrew: 0x0590 - 0x05FF
      // Arabic / Persian / Pashto / Urdu: 0x0600 - 0x06FF
      // Arabic Supplement: 0x0750 - 0x077F
      // Thaana: 0x0780 - 0x07BF
      // Arabic Extended-A: 0x08A0 - 0x08FF
      // Arabic Presentation Forms-A: 0xFB50 - 0xFDFF
      // Arabic Presentation Forms-B: 0xFE70 - 0xFEFF
      if ((rune >= 0x0590 && rune <= 0x05FF) ||
          (rune >= 0x0600 && rune <= 0x06FF) ||
          (rune >= 0x0750 && rune <= 0x077F) ||
          (rune >= 0x0780 && rune <= 0x07BF) ||
          (rune >= 0x08A0 && rune <= 0x08FF) ||
          (rune >= 0xFB50 && rune <= 0xFDFF) ||
          (rune >= 0xFE70 && rune <= 0xFEFF)) {
        return true;
      }

      // If first strong letter is Latin / Cyrillic / etc., it is LTR
      if ((rune >= 0x0041 && rune <= 0x005A) ||
          (rune >= 0x0061 && rune <= 0x007A) ||
          (rune >= 0x00C0 && rune <= 0x024F)) {
        return false;
      }
    }
    return false;
  }

  /// Get the appropriate [TextDirection] for a given string
  static TextDirection getDirection(String? text, {TextDirection fallback = TextDirection.ltr}) {
    if (text == null || text.trim().isEmpty) return fallback;
    return isRtl(text) ? TextDirection.rtl : TextDirection.ltr;
  }

  /// Get the appropriate [TextAlign] for a given string
  static TextAlign getAlign(String? text, {TextAlign fallback = TextAlign.left}) {
    if (text == null || text.trim().isEmpty) return fallback;
    return isRtl(text) ? TextAlign.right : TextAlign.left;
  }
}
