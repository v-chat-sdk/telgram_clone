import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'base_message.dart';
import 'message_status.dart';

/// Sticker message (no bubble background)
class StickerMessage extends BaseMessage {
  final String stickerUrl;
  const StickerMessage({
    super.key,
    required super.isOutgoing,
    required super.time,
    required this.stickerUrl,
    super.status,
  }) : super(showTail: false);
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          left: isOutgoing ? 50 : 8,
          right: isOutgoing ? 8 : 50,
          top: 2,
          bottom: 2,
        ),
        child: Column(
          crossAxisAlignment:
              isOutgoing ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            _buildStickerImage(),
            _buildTimeChip(),
          ],
        ),
      ),
    );
  }
  Widget _buildStickerImage() {
    return SizedBox(
      width: 160,
      height: 160,
      child: Image.network(
        stickerUrl,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey[200],
          child: const Icon(Icons.emoji_emotions, size: 64),
        ),
      ),
    );
  }
  Widget _buildTimeChip() {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: TelegramColors.serviceMessage,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              time,
              style: TelegramTextStyles.timeText.copyWith(color: Colors.white),
            ),
            if (isOutgoing) ...[
              const SizedBox(width: 2),
              Icon(
                status == MessageStatus.read ? Icons.done_all : Icons.check,
                size: 14,
                color: Colors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
