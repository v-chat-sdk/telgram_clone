import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import 'telegram_bubble_painter.dart';

/// Base Telegram-style message bubble wrapper
class TelegramBubble extends StatelessWidget {
  final Widget child;
  final bool isOutgoing;
  final bool showTail;
  final EdgeInsets? padding;
  final double? maxWidth;
  const TelegramBubble({
    super.key,
    required this.child,
    required this.isOutgoing,
    this.showTail = true,
    this.padding,
    this.maxWidth,
  });
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bubbleColor = isOutgoing
        ? TelegramColors.outgoingBubble(context)
        : TelegramColors.incomingBubble(context);
    return Align(
      alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          left: isOutgoing ? 50 : 4,
          right: isOutgoing ? 4 : 50,
          top: 1,
          bottom: 1,
        ),
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? MediaQuery.of(context).size.width * 0.78,
        ),
        child: CustomPaint(
          painter: TelegramBubblePainter(
            color: bubbleColor,
            isOutgoing: isOutgoing,
            showTail: showTail,
            showShadow: !isDark,
          ),
          child: Padding(
            padding: padding ?? EdgeInsets.only(
              left: isOutgoing ? 10 : 14,
              right: isOutgoing ? 14 : 10,
              top: 6,
              bottom: 6,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
