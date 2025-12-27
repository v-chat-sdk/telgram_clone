import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'message_status.dart';

/// Base abstract class for all message bubbles
/// Contains shared properties and helper methods
abstract class BaseMessage extends StatelessWidget {
  final bool isOutgoing;
  final String time;
  final MessageStatus status;
  final bool showTail;
  const BaseMessage({
    super.key,
    required this.isOutgoing,
    required this.time,
    this.status = MessageStatus.read,
    this.showTail = true,
  });
  /// Get text color based on message direction
  Color getTextColor(BuildContext context) => isOutgoing
      ? TelegramColors.outgoingText(context)
      : TelegramColors.incomingText(context);
  /// Get meta color based on message direction
  Color getMetaColor(BuildContext context) => isOutgoing
      ? TelegramColors.outgoingMeta(context)
      : TelegramColors.incomingMeta(context);
  /// Build the time and status indicator widget
  Widget buildMeta(BuildContext context, {Color? overrideColor}) {
    final metaColor = overrideColor ?? getMetaColor(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(time, style: TelegramTextStyles.timeText.copyWith(color: metaColor)),
        if (isOutgoing) ...[
          const SizedBox(width: 2),
          _buildStatusIcon(metaColor),
        ],
      ],
    );
  }
  /// Build status icon (check marks)
  Widget _buildStatusIcon(Color metaColor) {
    final IconData icon;
    final Color color;
    switch (status) {
      case MessageStatus.sending:
        icon = Icons.access_time;
        color = metaColor;
      case MessageStatus.sent:
        icon = Icons.check;
        color = metaColor;
      case MessageStatus.delivered:
        icon = Icons.done_all;
        color = metaColor;
      case MessageStatus.read:
        icon = Icons.done_all;
        color = TelegramColors.lightReadReceipt;
    }
    return Icon(icon, size: 15, color: color);
  }
  /// Build message text with meta info in a row
  Widget buildTextWithMeta(BuildContext context, String text, {Color? textColor}) {
    final color = textColor ?? getTextColor(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Flexible(
          child: Text(
            text,
            style: TelegramTextStyles.messageText.copyWith(color: color),
          ),
        ),
        const SizedBox(width: 6),
        buildMeta(context),
      ],
    );
  }
}
