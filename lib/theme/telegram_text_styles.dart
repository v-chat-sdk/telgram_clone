import 'package:flutter/material.dart';

/// Telegram iOS typography styles
/// Uses system font (SF Pro on iOS/macOS, Roboto on Android)
class TelegramTextStyles {
  TelegramTextStyles._();
  // Font family - use system default for native look
  static const String? fontFamily = null; // Uses platform default
  // ============== MESSAGE TEXT ==============
  /// Regular message text - 17pt on iOS
  static const TextStyle messageText = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    height: 1.35,
    letterSpacing: -0.4,
  );
  /// Message text for smaller bubbles
  static const TextStyle messageTextSmall = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.3,
    letterSpacing: -0.3,
  );
  // ============== META TEXT ==============
  /// Time stamp text - 11pt
  static const TextStyle timeText = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
  );
  /// Duration text (voice messages)
  static const TextStyle durationText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
  );
  // ============== SENDER NAME ==============
  /// Sender name in group chats - 13pt semibold
  static const TextStyle senderName = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );
  // ============== REPLY PREVIEW ==============
  /// Reply author name
  static const TextStyle replyName = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );
  /// Reply text preview
  static const TextStyle replyText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.2,
  );
  // ============== FORWARDED ==============
  /// Forwarded header
  static const TextStyle forwardedLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    letterSpacing: -0.1,
  );
  /// Forwarded from name
  static const TextStyle forwardedFrom = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );
  // ============== LINK PREVIEW ==============
  /// Site name
  static const TextStyle linkSiteName = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );
  /// Link title
  static const TextStyle linkTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );
  /// Link description
  static const TextStyle linkDescription = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
  );
  // ============== CAPTION ==============
  /// Image/video caption
  static const TextStyle caption = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.3,
    letterSpacing: -0.3,
  );
  // ============== DATE CHIP ==============
  /// Date separator text
  static const TextStyle dateChip = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );
  // ============== APP BAR ==============
  /// Chat title
  static const TextStyle chatTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
  );
  /// Chat subtitle (last seen, typing...)
  static const TextStyle chatSubtitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
  );
  // ============== INPUT BAR ==============
  /// Message input placeholder
  static const TextStyle inputHint = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.4,
  );
  /// Message input text
  static const TextStyle inputText = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.4,
  );
}
