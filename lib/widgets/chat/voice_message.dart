import 'package:flutter/material.dart';
import '../../theme/telegram_colors.dart';
import '../../theme/telegram_text_styles.dart';
import 'base_message.dart';
import 'message_status.dart';
import 'telegram_bubble.dart';

/// Voice message with waveform
class VoiceMessage extends BaseMessage {
  final String duration;
  final bool isPlaying;
  final double progress;
  const VoiceMessage({
    super.key,
    required super.isOutgoing,
    required super.time,
    required this.duration,
    super.status,
    super.showTail,
    this.isPlaying = false,
    this.progress = 0.0,
  });
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final waveColor = isDark
        ? TelegramColors.voiceWaveformDark
        : TelegramColors.voiceWaveform;
    final metaColor = getMetaColor(context);
    return TelegramBubble(
      isOutgoing: isOutgoing,
      showTail: showTail,
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildPlayButton(waveColor),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildWaveform(waveColor),
                const SizedBox(height: 2),
                _buildDurationRow(metaColor),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildPlayButton(Color waveColor) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(color: waveColor, shape: BoxShape.circle),
      child: Icon(
        isPlaying ? Icons.pause : Icons.play_arrow,
        color: Colors.white,
        size: 28,
      ),
    );
  }
  Widget _buildWaveform(Color waveColor) {
    return SizedBox(
      height: 28,
      width: 150,
      child: CustomPaint(painter: WaveformPainter(color: waveColor, progress: progress)),
    );
  }
  Widget _buildDurationRow(Color metaColor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          duration,
          style: TelegramTextStyles.durationText.copyWith(color: metaColor),
        ),
        const Spacer(),
        Text(time, style: TelegramTextStyles.timeText.copyWith(color: metaColor)),
        if (isOutgoing) ...[
          const SizedBox(width: 2),
          Icon(
            status == MessageStatus.read ? Icons.done_all : Icons.check,
            size: 14,
            color: status == MessageStatus.read
                ? TelegramColors.lightReadReceipt
                : metaColor,
          ),
        ],
      ],
    );
  }
}

/// Waveform visualization painter
class WaveformPainter extends CustomPainter {
  final Color color;
  final double progress;
  WaveformPainter({required this.color, required this.progress});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    final playedPaint = Paint()
      ..color = color.withValues(alpha: 0.4)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    const barCount = 35;
    final barWidth = size.width / barCount;
    for (int i = 0; i < barCount; i++) {
      final x = i * barWidth + barWidth / 2;
      final heightFactor = (0.3 + 0.7 * ((i * 7 + 3) % 10) / 10);
      final barHeight = size.height * heightFactor;
      final y = (size.height - barHeight) / 2;
      final isPlayed = i / barCount <= progress;
      canvas.drawLine(
        Offset(x, y),
        Offset(x, y + barHeight),
        isPlayed ? paint : playedPaint,
      );
    }
  }
  @override
  bool shouldRepaint(WaveformPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.progress != progress;
}
