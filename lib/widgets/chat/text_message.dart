import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'base_message.dart';
import 'telegram_bubble.dart';

/// Simple text message bubble
class TextMessage extends BaseMessage {
  final String text;
  final String? senderName;
  final int? senderColorIndex;
  const TextMessage({
    super.key,
    required this.text,
    required super.isOutgoing,
    required super.time,
    super.status,
    super.showTail,
    this.senderName,
    this.senderColorIndex,
  });
  @override
  Widget build(BuildContext context) {
    return TelegramBubble(
      isOutgoing: isOutgoing,
      showTail: showTail,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (senderName != null && !isOutgoing)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                senderName!,
                style: TelegramTextStyles.senderName.copyWith(
                  color: TelegramColors.senderColor(senderColorIndex ?? 0),
                ),
              ),
            ),
          buildTextWithMeta(context, text),
        ],
      ),
    );
  }
}
