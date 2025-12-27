import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'base_message.dart';
import 'message_status.dart';

/// Message with image
class ImageMessage extends BaseMessage {
  final String? caption;
  final String imageUrl;
  final double imageWidth;
  final double imageHeight;
  const ImageMessage({
    super.key,
    this.caption,
    required super.isOutgoing,
    required super.time,
    required this.imageUrl,
    this.imageWidth = 250,
    this.imageHeight = 180,
    super.status,
    super.showTail,
  });
  bool get _hasCaption => caption != null && caption!.isNotEmpty;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          left: isOutgoing ? 50 : 4,
          right: isOutgoing ? 4 : 50,
          top: 1,
          bottom: 1,
        ),
        constraints: BoxConstraints(maxWidth: imageWidth + 6),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Container(
            color: isOutgoing
                ? TelegramColors.outgoingBubble(context)
                : TelegramColors.incomingBubble(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageSection(context),
                if (_hasCaption) _buildCaptionSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: imageWidth,
          height: imageHeight,
          color: Colors.grey[300],
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Center(
              child: Icon(Icons.image, size: 48, color: Colors.grey[400]),
            ),
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
          ),
        ),
        if (!_hasCaption) _buildTimeOverlay(),
      ],
    );
  }
  Widget _buildTimeOverlay() {
    return Positioned(
      right: 8,
      bottom: 6,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: TelegramColors.imageOverlay,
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
  Widget _buildCaptionSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(
            child: Text(
              caption!,
              style: TelegramTextStyles.caption.copyWith(
                color: TelegramColors.outgoingText(context),
              ),
            ),
          ),
          const SizedBox(width: 6),
          buildMeta(context),
        ],
      ),
    );
  }
}
