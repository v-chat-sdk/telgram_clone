import 'package:flutter/material.dart';

/// Telegram iOS exact color scheme
/// Based on Telegram iOS default theme analysis
class TelegramColors {
  TelegramColors._();

  // ============== LIGHT MODE ==============

  /// Light mode outgoing message bubble (green tint)
  static const Color lightOutgoingBubble = Color(0xFFEFFEDD);

  /// Light mode outgoing bubble gradient (optional)
  static const Color lightOutgoingBubbleGradient = Color(0xFFD8FEC5);

  /// Light mode incoming message bubble (white)
  static const Color lightIncomingBubble = Color(0xFFFFFFFF);

  /// Light mode chat background
  static const Color lightChatBackground = Color(0xFFD6E4EB);

  /// Light mode chat background gradient top
  static const Color lightChatBackgroundTop = Color(0xFFC8D9E1);

  /// Light mode outgoing text color
  static const Color lightOutgoingText = Color(0xFF000000);

  /// Light mode incoming text color
  static const Color lightIncomingText = Color(0xFF000000);

  /// Light mode outgoing time/meta color
  static const Color lightOutgoingMeta = Color(0xFF4FAC4E);

  /// Light mode incoming time/meta color
  static const Color lightIncomingMeta = Color(0xFF8E8E93);

  /// Light mode read receipt (double check) color
  static const Color lightReadReceipt = Color(0xFF4FAC4E);

  /// Light mode unread receipt color
  static const Color lightUnreadReceipt = Color(0xFF4FAC4E);

  /// Light mode link color
  static const Color lightLink = Color(0xFF007AFF);

  /// Light mode reply bar color
  static const Color lightReplyBar = Color(0xFF4FAC4E);

  /// Light mode reply bar incoming
  static const Color lightReplyBarIncoming = Color(0xFF007AFF);

  /// Light mode sender name colors (for groups)
  static const List<Color> lightSenderColors = [
    Color(0xFFE17076), // Red
    Color(0xFF7BC862), // Green
    Color(0xFFE5A545), // Orange
    Color(0xFF65AADD), // Blue
    Color(0xFFA695E7), // Purple
    Color(0xFFEE7AAE), // Pink
    Color(0xFF6EC9CB), // Cyan
    Color(0xFFFAA774), // Coral
  ];

  // ============== DARK MODE ==============

  /// Dark mode outgoing message bubble
  static const Color darkOutgoingBubble = Color(0xFF3D6A5A);

  /// Dark mode incoming message bubble
  static const Color darkIncomingBubble = Color(0xFF1D2733);

  /// Dark mode chat background
  static const Color darkChatBackground = Color(0xFF0F1419);

  /// Dark mode outgoing text color
  static const Color darkOutgoingText = Color(0xFFFFFFFF);

  /// Dark mode incoming text color
  static const Color darkIncomingText = Color(0xFFFFFFFF);

  /// Dark mode outgoing time/meta color
  static const Color darkOutgoingMeta = Color(0xFFAAD49B);

  /// Dark mode incoming time/meta color
  static const Color darkIncomingMeta = Color(0xFF6D7F8F);

  /// Dark mode read receipt color
  static const Color darkReadReceipt = Color(0xFFAAD49B);

  /// Dark mode link color
  static const Color darkLink = Color(0xFF5EB5F7);

  /// Dark mode reply bar color
  static const Color darkReplyBar = Color(0xFF5EB5F7);

  // ============== COMMON COLORS ==============

  /// App bar background (Telegram blue)
  static const Color appBarBackground = Color(0xFF517DA2);

  /// Primary accent color
  static const Color accent = Color(0xFF007AFF);

  /// Voice message waveform color
  static const Color voiceWaveform = Color(0xFF4FAC4E);

  /// Voice message waveform dark
  static const Color voiceWaveformDark = Color(0xFFAAD49B);

  /// Image overlay (for time on images)
  static const Color imageOverlay = Color(0x99000000);

  /// Forwarded message header color
  static const Color forwardedHeader = Color(0xFF4FAC4E);

  /// Service message background (date chips, etc)
  static const Color serviceMessage = Color(0x66000000);

  /// Selection color
  static const Color selection = Color(0x334FAC4E);

  // ============== HELPER METHODS ==============

  /// Get outgoing bubble color based on brightness
  static Color outgoingBubble(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkOutgoingBubble
        : lightOutgoingBubble;
  }

  /// Get incoming bubble color based on brightness
  static Color incomingBubble(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkIncomingBubble
        : lightIncomingBubble;
  }

  /// Get outgoing text color
  static Color outgoingText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkOutgoingText
        : lightOutgoingText;
  }

  /// Get incoming text color
  static Color incomingText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkIncomingText
        : lightIncomingText;
  }

  /// Get outgoing meta color
  static Color outgoingMeta(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkOutgoingMeta
        : lightOutgoingMeta;
  }

  /// Get incoming meta color
  static Color incomingMeta(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkIncomingMeta
        : lightIncomingMeta;
  }

  /// Get chat background
  static Color chatBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkChatBackground
        : lightChatBackground;
  }

  /// Get sender color by index (for group chats)
  static Color senderColor(int index) {
    return lightSenderColors[index % lightSenderColors.length];
  }
}
