import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'base_message.dart';
import 'telegram_bubble.dart';

/// Message with link preview
class LinkPreviewMessage extends BaseMessage {
  final String text;
  final String previewTitle;
  final String previewDescription;
  final String? previewImageUrl;
  final String siteName;
  const LinkPreviewMessage({
    super.key,
    required this.text,
    required super.isOutgoing,
    required super.time,
    required this.previewTitle,
    required this.previewDescription,
    required this.siteName,
    this.previewImageUrl,
    super.status,
    super.showTail,
  });
  Color _getLinkColor() => isOutgoing
      ? TelegramColors.lightLink
      : TelegramColors.lightReplyBarIncoming;
  @override
  Widget build(BuildContext context) {
    final textColor = getTextColor(context);
    final linkColor = _getLinkColor();
    return TelegramBubble(
      isOutgoing: isOutgoing,
      showTail: showTail,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLinkPreview(textColor, linkColor),
          const SizedBox(height: 6),
          buildTextWithMeta(context, text, textColor: linkColor),
        ],
      ),
    );
  }
  Widget _buildLinkPreview(Color textColor, Color linkColor) {
    return Container(
      padding: const EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: linkColor, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            siteName,
            style: TelegramTextStyles.linkSiteName.copyWith(color: linkColor),
          ),
          Text(
            previewTitle,
            style: TelegramTextStyles.linkTitle.copyWith(color: textColor),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            previewDescription,
            style: TelegramTextStyles.linkDescription.copyWith(
              color: textColor.withValues(alpha: 0.7),
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          if (previewImageUrl != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  previewImageUrl!,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
