import 'package:flutter/material.dart';
import 'telegram_bubble_painter.dart';

/// Message status for read receipts
enum MessageStatus { sending, sent, delivered, read }

/// Position in a message group
enum BubblePosition { single, first, middle, last }

/// Telegram iOS-style message bubble widget
class MessageBubble extends StatelessWidget {
  final String text;
  final bool isOutgoing;
  final DateTime time;
  final MessageStatus status;
  final BubblePosition position;
  final String? senderName;
  final Color? senderNameColor;
  final Widget? replyContent;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isOutgoing,
    required this.time,
    this.status = MessageStatus.read,
    this.position = BubblePosition.single,
    this.senderName,
    this.senderNameColor,
    this.replyContent,
    this.onTap,
    this.onLongPress,
  });

  /// Show tail only for last message in group or single message
  bool get _showTail =>
      position == BubblePosition.single || position == BubblePosition.last;

  /// Get bubble colors based on theme
  Color _getBubbleColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isOutgoing) {
      return isDark
          ? const Color(0xFF3D6A5A) // Dark mode outgoing
          : const Color(0xFFE1FFC7); // Light mode outgoing (Telegram green)
    }
    return isDark
        ? const Color(0xFF262628) // Dark mode incoming
        : Colors.white; // Light mode incoming
  }

  /// Get text color
  Color _getTextColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? Colors.white : Colors.black;
  }

  /// Get time/meta text color
  Color _getMetaColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isOutgoing) {
      return isDark
          ? Colors.white.withValues(alpha: 0.6)
          : const Color(0xFF5B9A5B); // Green tint for outgoing
    }
    return isDark
        ? Colors.white.withValues(alpha: 0.5)
        : const Color(0xFF8E8E93);
  }

  /// Format time
  String get _formattedTime {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// Build read receipt icon
  Widget _buildStatusIcon(BuildContext context) {
    final color = _getMetaColor(context);
    const size = 16.0;
    switch (status) {
      case MessageStatus.sending:
        return Icon(Icons.access_time, size: size, color: color);
      case MessageStatus.sent:
        return Icon(Icons.check, size: size, color: color);
      case MessageStatus.delivered:
        return Icon(Icons.done_all, size: size, color: color);
      case MessageStatus.read:
        return Icon(Icons.done_all, size: size, color: const Color(0xFF4CD964));
    }
  }

  /// Get margin based on position
  EdgeInsets _getMargin() {
    const horizontal = 8.0;
    switch (position) {
      case BubblePosition.single:
        return const EdgeInsets.symmetric(horizontal: horizontal, vertical: 2);
      case BubblePosition.first:
        return const EdgeInsets.only(
            left: horizontal, right: horizontal, top: 2, bottom: 1);
      case BubblePosition.middle:
        return const EdgeInsets.symmetric(horizontal: horizontal, vertical: 1);
      case BubblePosition.last:
        return const EdgeInsets.only(
            left: horizontal, right: horizontal, top: 1, bottom: 2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bubbleColor = _getBubbleColor(context);
    final textColor = _getTextColor(context);
    final metaColor = _getMetaColor(context);
    return Align(
      alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: _getMargin(),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: GestureDetector(
          onTap: onTap,
          onLongPress: onLongPress,
          child: CustomPaint(
            painter: TelegramBubblePainter(
              color: bubbleColor,
              isOutgoing: isOutgoing,
              showTail: _showTail,
              showShadow: !Theme.of(context).brightness.isDark,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                left: isOutgoing ? 12 : 16,
                right: isOutgoing ? 16 : 12,
                top: 8,
                bottom: 8,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Sender name (for group chats)
                  if (senderName != null && !isOutgoing) ...[
                    Text(
                      senderName!,
                      style: TextStyle(
                        color: senderNameColor ?? Colors.blue,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                  ],
                  // Reply preview
                  if (replyContent != null) ...[
                    replyContent!,
                    const SizedBox(height: 4),
                  ],
                  // Message text with time and status
                  _buildMessageWithMeta(context, textColor, metaColor),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageWithMeta(
      BuildContext context, Color textColor, Color metaColor) {
    // Use Stack to overlay time on text for better layout
    return Stack(
      children: [
        // Invisible placeholder for time to reserve space
        Padding(
          padding: const EdgeInsets.only(right: 70),
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              height: 1.3,
            ),
          ),
        ),
        // Actual text
        Positioned.fill(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              height: 1.3,
            ),
          ),
        ),
        // Time and status positioned at bottom-right
        Positioned(
          right: 0,
          bottom: 0,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _formattedTime,
                style: TextStyle(
                  color: metaColor,
                  fontSize: 11,
                ),
              ),
              if (isOutgoing) ...[
                const SizedBox(width: 3),
                _buildStatusIcon(context),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

extension on Brightness {
  bool get isDark => this == Brightness.dark;
}

/// Simple iOS/Telegram-style message bubble
/// Uses exact bezier curves from iOS implementation
class SimpleMessageBubble extends StatelessWidget {
  final String text;
  final bool isOutgoing;
  final String time;
  final bool showTail;
  final MessageStatus status;

  const SimpleMessageBubble({
    super.key,
    required this.text,
    required this.isOutgoing,
    required this.time,
    this.showTail = true,
    this.status = MessageStatus.read,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bubbleColor = isOutgoing
        ? (isDark ? const Color(0xFF3D6A5A) : const Color(0xFFE1FFC7))
        : (isDark ? const Color(0xFF262628) : Colors.white);
    final textColor = isDark ? Colors.white : Colors.black;
    final metaColor = isOutgoing
        ? (isDark
            ? Colors.white.withValues(alpha: 0.6)
            : const Color(0xFF5B9A5B))
        : (isDark
            ? Colors.white.withValues(alpha: 0.5)
            : const Color(0xFF8E8E93));
    return Align(
      alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          left: isOutgoing ? 50 : 4,
          right: isOutgoing ? 4 : 50,
          top: 1,
          bottom: 1,
        ),
        child: CustomPaint(
          painter: TelegramBubblePainter(
            color: bubbleColor,
            isOutgoing: isOutgoing,
            showTail: showTail,
            showShadow: !isDark,
          ),
          child: Padding(
            // Extra padding on tail side to account for tail curve
            padding: EdgeInsets.only(
              left: isOutgoing ? 12 : 16,
              right: isOutgoing ? 16 : 12,
              top: 8,
              bottom: 8,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    text,
                    style: TextStyle(color: textColor, fontSize: 16),
                  ),
                ),
                const SizedBox(width: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      time,
                      style: TextStyle(color: metaColor, fontSize: 11),
                    ),
                    if (isOutgoing) ...[
                      const SizedBox(width: 2),
                      Icon(
                        status == MessageStatus.read
                            ? Icons.done_all
                            : Icons.check,
                        size: 15,
                        color: status == MessageStatus.read
                            ? const Color(0xFF4CD964)
                            : metaColor,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
