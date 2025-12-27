import 'package:flutter/material.dart';

/// iOS/Telegram-style message bubble painter
/// Uses exact bezier curves from iOS iMessage implementation
class TelegramBubblePainter extends CustomPainter {
  final Color color;
  final bool isOutgoing;
  final bool showTail;
  final bool showShadow;
  final Color? shadowColor;

  TelegramBubblePainter({
    required this.color,
    this.isOutgoing = true,
    this.showTail = true,
    this.showShadow = true,
    this.shadowColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = showTail
        ? (isOutgoing
            ? _createOutgoingBubblePath(size)
            : _createIncomingBubblePath(size))
        : _createSimpleBubblePath(size);
    // Draw shadow
    if (showShadow) {
      final shadowPaint = Paint()
        ..color = shadowColor ?? Colors.black.withValues(alpha: 0.1)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
      canvas.drawPath(path.shift(const Offset(0, 1)), shadowPaint);
    }
    // Draw bubble
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
  }

  Path _createSimpleBubblePath(Size size) {
    return Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(18),
      ));
  }

  /// Outgoing bubble - tail on bottom-right
  /// Based on iOS iMessage bezier path
  Path _createOutgoingBubblePath(Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path();
    // Start at bottom-left of main content area
    path.moveTo(w - 20, h);
    // Bottom edge going left
    path.lineTo(18, h);
    // Bottom-left corner
    path.cubicTo(8, h, 0, h - 8, 0, h - 18);
    // Left edge going up
    path.lineTo(0, 18);
    // Top-left corner
    path.cubicTo(0, 8, 8, 0, 18, 0);
    // Top edge going right
    path.lineTo(w - 20, 0);
    // Top-right corner (before tail area)
    path.cubicTo(w - 12, 0, w - 5, 8, w - 5, 18);
    // Right edge going down (stops before tail)
    path.lineTo(w - 5, h - 12);
    // THE TAIL - curved hook shape
    // Curve down to tail tip
    path.cubicTo(w - 5, h - 1, w, h, w, h);
    // Extend slightly past edge
    path.lineTo(w + 1, h);
    // Curve back creating the hook
    path.cubicTo(w - 4, h + 1, w - 8, h - 1, w - 12, h - 4);
    // Final curve back to starting point
    path.cubicTo(w - 15, h, w - 20, h, w - 20, h);
    path.close();
    return path;
  }

  /// Incoming bubble - tail on bottom-left
  /// Mirrored version of outgoing
  Path _createIncomingBubblePath(Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path();
    // Start at bottom-right of main content area
    path.moveTo(20, h);
    // Bottom edge going right
    path.lineTo(w - 18, h);
    // Bottom-right corner
    path.cubicTo(w - 8, h, w, h - 8, w, h - 18);
    // Right edge going up
    path.lineTo(w, 18);
    // Top-right corner
    path.cubicTo(w, 8, w - 8, 0, w - 18, 0);
    // Top edge going left
    path.lineTo(20, 0);
    // Top-left corner (before tail area)
    path.cubicTo(12, 0, 5, 8, 5, 18);
    // Left edge going down (stops before tail)
    path.lineTo(5, h - 12);
    // THE TAIL - curved hook shape (mirrored)
    // Curve down to tail tip
    path.cubicTo(5, h - 1, 0, h, 0, h);
    // Extend slightly past edge
    path.lineTo(-1, h);
    // Curve back creating the hook
    path.cubicTo(4, h + 1, 8, h - 1, 12, h - 4);
    // Final curve back to starting point
    path.cubicTo(15, h, 20, h, 20, h);
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(TelegramBubblePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.isOutgoing != isOutgoing ||
        oldDelegate.showTail != showTail ||
        oldDelegate.showShadow != showShadow;
  }
}

/// Standalone tail painter for use with Row layout
class TelegramTailPainter extends CustomPainter {
  final Color color;
  final bool isOutgoing;

  TelegramTailPainter({required this.color, required this.isOutgoing});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final path = Path();
    final w = size.width;
    final h = size.height;
    if (isOutgoing) {
      // Tail extends from left edge, curves right and hooks back
      path.moveTo(0, 0);
      path.lineTo(0, h - 12);
      // Curve to tip
      path.cubicTo(0, h - 1, w - 2, h, w, h);
      // Hook back
      path.cubicTo(w - 6, h + 1, w - 10, h - 1, 0, h - 6);
      path.close();
    } else {
      // Mirror for incoming
      path.moveTo(w, 0);
      path.lineTo(w, h - 12);
      // Curve to tip
      path.cubicTo(w, h - 1, 2, h, 0, h);
      // Hook back
      path.cubicTo(6, h + 1, 10, h - 1, w, h - 6);
      path.close();
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(TelegramTailPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.isOutgoing != isOutgoing;
}
