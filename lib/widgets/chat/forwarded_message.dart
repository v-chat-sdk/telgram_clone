import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'base_message.dart';
import 'telegram_bubble.dart';

/// Forwarded message with header
class ForwardedMessage extends BaseMessage {
  final String text;
  final String forwardedFrom;
  const ForwardedMessage({
    super.key,
    required this.text,
    required super.isOutgoing,
    required super.time,
    required this.forwardedFrom,
    super.status,
    super.showTail,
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
          _buildForwardedHeader(),
          const SizedBox(height: 4),
          buildTextWithMeta(context, text),
        ],
      ),
    );
  }
  Widget _buildForwardedHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Forwarded message',
          style: TelegramTextStyles.forwardedLabel.copyWith(
            color: TelegramColors.forwardedHeader,
          ),
        ),
        Text(
          'From $forwardedFrom',
          style: TelegramTextStyles.forwardedFrom.copyWith(
            color: TelegramColors.forwardedHeader,
          ),
        ),
      ],
    );
  }
}
