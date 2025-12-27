import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'base_message.dart';
import 'telegram_bubble.dart';

/// Message with reply preview
class ReplyMessage extends BaseMessage {
  final String text;
  final String repliedToName;
  final String repliedToText;
  const ReplyMessage({
    super.key,
    required this.text,
    required super.isOutgoing,
    required super.time,
    required this.repliedToName,
    required this.repliedToText,
    super.status,
    super.showTail,
  });
  Color _getReplyBarColor() => isOutgoing
      ? TelegramColors.lightReplyBar
      : TelegramColors.lightReplyBarIncoming;
  @override
  Widget build(BuildContext context) {
    final textColor = getTextColor(context);
    final replyBarColor = _getReplyBarColor();
    return TelegramBubble(
      isOutgoing: isOutgoing,
      showTail: showTail,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildReplyPreview(textColor, replyBarColor),
          const SizedBox(height: 4),
          buildTextWithMeta(context, text),
        ],
      ),
    );
  }
  Widget _buildReplyPreview(Color textColor, Color replyBarColor) {
    return Container(
      padding: const EdgeInsets.only(left: 8, top: 4, bottom: 4, right: 8),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: replyBarColor, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            repliedToName,
            style: TelegramTextStyles.replyName.copyWith(color: replyBarColor),
          ),
          Text(
            repliedToText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TelegramTextStyles.replyText.copyWith(
              color: textColor.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}
