import 'package:flutter/material.dart';
import '../theme/telegram_colors.dart';
import '../theme/telegram_text_styles.dart';
import '../widgets/chat/message_types.dart';

/// Demo page to test all Telegram-style message types
class ChatDemoPage extends StatefulWidget {
  const ChatDemoPage({super.key});
  @override
  State<ChatDemoPage> createState() => _ChatDemoPageState();
}

class _ChatDemoPageState extends State<ChatDemoPage> {
  bool _isDarkMode = false;
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDarkMode ? _darkTheme : _lightTheme,
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            backgroundColor: TelegramColors.appBarBackground,
            foregroundColor: Colors.white,
            title: Row(
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'John Doe',
                        style: TelegramTextStyles.chatTitle.copyWith(color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'last seen recently',
                        style: TelegramTextStyles.chatSubtitle.copyWith(color: Colors.white70),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              // Dark mode toggle
              IconButton(
                icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => setState(() => _isDarkMode = !_isDarkMode),
                tooltip: 'Toggle dark mode',
              ),
              IconButton(icon: const Icon(Icons.call), onPressed: () {}),
              IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
            ],
          ),
          body: Container(
            decoration: BoxDecoration(
              color: TelegramColors.chatBackground(context),
              gradient: _isDarkMode
                  ? null
                  : const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        TelegramColors.lightChatBackgroundTop,
                        TelegramColors.lightChatBackground
                      ],
                    ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    children: [
                      // Date chip
                      const DateChip(date: 'Today'),
                      const SizedBox(height: 8),
                      // === TEXT MESSAGES ===
                      const TextMessage(
                        text: 'Hey! How are you?',
                        isOutgoing: false,
                        time: '10:30',
                        showTail: false,
                      ),
                      const TextMessage(
                        text: 'I wanted to show you all the message types!',
                        isOutgoing: false,
                        time: '10:30',
                        showTail: true,
                      ),
                      const SizedBox(height: 6),
                      const TextMessage(
                        text: "Hi! Sure, let's see them all!",
                        isOutgoing: true,
                        time: '10:32',
                        showTail: true,
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 12),
                      // === REPLY MESSAGE ===
                      _buildSectionLabel('Reply Message'),
                      const ReplyMessage(
                        text: 'This is a reply to your message!',
                        isOutgoing: true,
                        time: '10:33',
                        repliedToName: 'John Doe',
                        repliedToText: 'Hey! How are you?',
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 6),
                      const ReplyMessage(
                        text: 'Let me reply to that as well',
                        isOutgoing: false,
                        time: '10:34',
                        repliedToName: 'You',
                        repliedToText: 'This is a reply to your message!',
                      ),
                      const SizedBox(height: 12),
                      // === IMAGE MESSAGE ===
                      _buildSectionLabel('Image Message'),
                      const ImageMessage(
                        imageUrl: 'https://picsum.photos/400/300',
                        isOutgoing: false,
                        time: '10:35',
                        imageWidth: 260,
                        imageHeight: 180,
                      ),
                      const SizedBox(height: 6),
                      const ImageMessage(
                        imageUrl: 'https://picsum.photos/400/280',
                        caption: 'Check out this beautiful photo!',
                        isOutgoing: true,
                        time: '10:36',
                        imageWidth: 260,
                        imageHeight: 180,
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 12),
                      // === VOICE MESSAGE ===
                      _buildSectionLabel('Voice Message'),
                      const VoiceMessage(
                        isOutgoing: false,
                        time: '10:37',
                        duration: '0:42',
                        progress: 0.0,
                      ),
                      const SizedBox(height: 6),
                      const VoiceMessage(
                        isOutgoing: true,
                        time: '10:38',
                        duration: '1:23',
                        isPlaying: true,
                        progress: 0.45,
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 12),
                      // === FORWARDED MESSAGE ===
                      _buildSectionLabel('Forwarded Message'),
                      const ForwardedMessage(
                        text:
                            'This is an important announcement that was forwarded from another chat.',
                        isOutgoing: false,
                        time: '10:39',
                        forwardedFrom: 'Tech News Channel',
                      ),
                      const SizedBox(height: 6),
                      const ForwardedMessage(
                        text: 'Check out what I found!',
                        isOutgoing: true,
                        time: '10:40',
                        forwardedFrom: 'Alice',
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 12),
                      // === LINK PREVIEW MESSAGE ===
                      _buildSectionLabel('Link Preview Message'),
                      const LinkPreviewMessage(
                        text: 'https://flutter.dev',
                        isOutgoing: false,
                        time: '10:41',
                        siteName: 'flutter.dev',
                        previewTitle: 'Flutter - Build apps for any screen',
                        previewDescription:
                            'Flutter transforms the development process. Build, test, and deploy beautiful apps.',
                      ),
                      const SizedBox(height: 6),
                      const LinkPreviewMessage(
                        text: 'https://telegram.org',
                        isOutgoing: true,
                        time: '10:42',
                        siteName: 'telegram.org',
                        previewTitle: 'Telegram - A new era of messaging',
                        previewDescription:
                            'Fast, simple, secure – and free. Telegram is a cloud-based messenger.',
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 12),
                      // === STICKER MESSAGE ===
                      _buildSectionLabel('Sticker Message'),
                      const StickerMessage(
                        isOutgoing: false,
                        time: '10:43',
                        stickerUrl: 'https://picsum.photos/160/160',
                      ),
                      const SizedBox(height: 6),
                      const StickerMessage(
                        isOutgoing: true,
                        time: '10:44',
                        stickerUrl: 'https://picsum.photos/160/160?random=2',
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 12),
                      // === GROUP CHAT EXAMPLE ===
                      _buildSectionLabel('Group Chat (Sender Names)'),
                      const TextMessage(
                        text: 'Hello everyone!',
                        isOutgoing: false,
                        time: '10:45',
                        senderName: 'Alice',
                        senderColorIndex: 0,
                        showTail: true,
                      ),
                      const SizedBox(height: 4),
                      const TextMessage(
                        text: 'Hey Alice! Good to see you here.',
                        isOutgoing: false,
                        time: '10:46',
                        senderName: 'Bob',
                        senderColorIndex: 1,
                        showTail: true,
                      ),
                      const SizedBox(height: 4),
                      const TextMessage(
                        text: 'This is a great group chat!',
                        isOutgoing: false,
                        time: '10:47',
                        senderName: 'Charlie',
                        senderColorIndex: 2,
                        showTail: true,
                      ),
                      const SizedBox(height: 6),
                      const TextMessage(
                        text: 'Welcome to the demo!',
                        isOutgoing: true,
                        time: '10:48',
                        status: MessageStatus.read,
                      ),
                      const SizedBox(height: 12),
                      // === MESSAGE STATUS EXAMPLES ===
                      _buildSectionLabel('Message Status Examples'),
                      const TextMessage(
                        text: 'Sending...',
                        isOutgoing: true,
                        time: '10:49',
                        status: MessageStatus.sending,
                        showTail: false,
                      ),
                      const TextMessage(
                        text: 'Sent',
                        isOutgoing: true,
                        time: '10:49',
                        status: MessageStatus.sent,
                        showTail: false,
                      ),
                      const TextMessage(
                        text: 'Delivered',
                        isOutgoing: true,
                        time: '10:49',
                        status: MessageStatus.delivered,
                        showTail: false,
                      ),
                      const TextMessage(
                        text: 'Read',
                        isOutgoing: true,
                        time: '10:49',
                        status: MessageStatus.read,
                        showTail: true,
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
                _buildInputBar(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: TelegramColors.accent.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: TelegramColors.accent,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildInputBar(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: isDark ? const Color(0xFF1C1C1E) : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.attach_file),
              color: isDark ? Colors.grey[400] : Colors.grey[600],
              onPressed: () {},
            ),
            Expanded(
              child: TextField(
                style: TelegramTextStyles.inputText.copyWith(
                  color: isDark ? Colors.white : Colors.black,
                ),
                decoration: InputDecoration(
                  hintText: 'Message',
                  hintStyle: TelegramTextStyles.inputHint.copyWith(
                    color: isDark ? Colors.grey[500] : Colors.grey[600],
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: isDark ? const Color(0xFF2C2C2E) : Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.emoji_emotions_outlined),
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                    onPressed: () {},
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: TelegramColors.appBarBackground,
              child: IconButton(
                icon: const Icon(Icons.mic, color: Colors.white),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  ThemeData get _lightTheme => ThemeData(
        brightness: Brightness.light,
        primaryColor: TelegramColors.accent,
        scaffoldBackgroundColor: Colors.white,
      );

  ThemeData get _darkTheme => ThemeData(
        brightness: Brightness.dark,
        primaryColor: TelegramColors.accent,
        scaffoldBackgroundColor: TelegramColors.darkChatBackground,
      );
}
