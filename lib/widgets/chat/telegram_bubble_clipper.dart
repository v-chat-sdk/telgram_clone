import 'package:flutter/material.dart';

/// Telegram iOS-style message bubble clipper with curved tail
/// Based on iOS Telegram UI specifications:
/// - Corner radius: 17-18pt
/// - Tail width: ~10pt
/// - Tail height: ~18pt
/// - Curved bezier tail (not sharp triangle)
class TelegramBubbleClipper extends CustomClipper<Path> {
  final bool isOutgoing;
  final bool showTail;
  final double radius;
  final double tailWidth;
  final double tailHeight;

  TelegramBubbleClipper({
    this.isOutgoing = true,
    this.showTail = true,
    this.radius = 17.0,
    this.tailWidth = 10.0,
    this.tailHeight = 18.0,
  });

  @override
  Path getClip(Size size) {
    if (showTail) {
      return isOutgoing
          ? _createOutgoingBubblePath(size)
          : _createIncomingBubblePath(size);
    }
    return _createSimpleBubblePath(size);
  }

  /// Simple rounded rectangle bubble (no tail)
  Path _createSimpleBubblePath(Size size) {
    return Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(radius),
      ));
  }

  /// Outgoing message bubble with tail on bottom-right
  Path _createOutgoingBubblePath(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    final r = radius;
    final tw = tailWidth;
    final th = tailHeight;
    // Start from top-left corner (after radius)
    path.moveTo(r, 0);
    // Top edge
    path.lineTo(w - r, 0);
    // Top-right corner
    path.quadraticBezierTo(w, 0, w, r);
    // Right edge - stop before tail area
    path.lineTo(w, h - th - r);
    // Curve into tail starting point
    path.quadraticBezierTo(w, h - th, w - r * 0.3, h - th);
    // Small straight segment before tail
    path.lineTo(w - r * 0.5, h - th);
    // THE TAIL - iOS Telegram curved style
    // First curve going outward and down
    path.quadraticBezierTo(
      w + tw * 0.3, h - th * 0.5, // control point - curves outward
      w + tw * 0.8, h - th * 0.15, // end point - tail tip area
    );
    // Second curve - the sharp tip curving back
    path.quadraticBezierTo(
      w + tw, h, // control point - extends to tip
      w - r * 0.2, h - th * 0.7, // curves back into bubble
    );
    // Curve back to bottom edge
    path.quadraticBezierTo(
      w - r * 0.8, h - th * 0.5,
      w - r, h - th,
    );
    // Bottom edge
    path.lineTo(r, h - th);
    // Bottom-left corner
    path.quadraticBezierTo(0, h - th, 0, h - th - r);
    // Left edge
    path.lineTo(0, r);
    // Top-left corner
    path.quadraticBezierTo(0, 0, r, 0);
    path.close();
    return path;
  }

  /// Incoming message bubble with tail on bottom-left
  Path _createIncomingBubblePath(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    final r = radius;
    final tw = tailWidth;
    final th = tailHeight;
    // Start from top-left corner (after radius)
    path.moveTo(r, 0);
    // Top edge
    path.lineTo(w - r, 0);
    // Top-right corner
    path.quadraticBezierTo(w, 0, w, r);
    // Right edge
    path.lineTo(w, h - th - r);
    // Bottom-right corner
    path.quadraticBezierTo(w, h - th, w - r, h - th);
    // Bottom edge to tail
    path.lineTo(r, h - th);
    // Curve into tail area
    path.quadraticBezierTo(r * 0.8, h - th, r * 0.5, h - th);
    // THE TAIL - iOS Telegram curved style (mirrored)
    // First curve going outward and down
    path.quadraticBezierTo(
      -tw * 0.3, h - th * 0.5, // control point - curves outward
      -tw * 0.8, h - th * 0.15, // end point - tail tip area
    );
    // Second curve - the sharp tip curving back
    path.quadraticBezierTo(
      -tw, h, // control point - extends to tip
      r * 0.2, h - th * 0.7, // curves back into bubble
    );
    // Curve back to left edge
    path.quadraticBezierTo(
      r * 0.3, h - th * 0.5,
      0, h - th - r,
    );
    // Left edge
    path.lineTo(0, r);
    // Top-left corner
    path.quadraticBezierTo(0, 0, r, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(TelegramBubbleClipper oldClipper) {
    return oldClipper.isOutgoing != isOutgoing ||
        oldClipper.showTail != showTail ||
        oldClipper.radius != radius;
  }
}
