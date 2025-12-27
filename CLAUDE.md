# Telegram Clone Project Memory

## Chat Bubble Widget Architecture

### File Structure (`lib/widgets/chat/`)

```
lib/widgets/chat/
├── message_types.dart       # Barrel export (imports all message types)
├── message_status.dart      # MessageStatus enum (sending, sent, delivered, read)
├── base_message.dart        # BaseMessage abstract class with shared logic
├── telegram_bubble.dart     # TelegramBubble wrapper widget
├── telegram_bubble_painter.dart  # CustomPainter for iOS-style bubble with curved tail
├── text_message.dart        # TextMessage - simple text bubble
├── reply_message.dart       # ReplyMessage - message with reply preview
├── image_message.dart       # ImageMessage - image with optional caption
├── voice_message.dart       # VoiceMessage - audio with waveform (includes WaveformPainter)
├── forwarded_message.dart   # ForwardedMessage - with "Forwarded from" header
├── sticker_message.dart     # StickerMessage - no bubble background
├── date_chip.dart           # DateChip - date separator
└── link_preview_message.dart # LinkPreviewMessage - URL preview card
```

### Usage Pattern

All message types extend `BaseMessage` which provides:
- Shared properties: `isOutgoing`, `time`, `status`, `showTail`
- Helper methods: `getTextColor()`, `getMetaColor()`, `buildMeta()`, `buildTextWithMeta()`

Import via barrel file:
```dart
import 'package:telgram_clone/widgets/chat/message_types.dart';
```

### Theme Files (`lib/theme/`)

- `telegram_colors.dart` - Exact Telegram iOS color scheme (light/dark mode)
- `telegram_text_styles.dart` - Telegram iOS typography styles

### Demo Page

- `lib/pages/chat_demo_page.dart` - Shows all message types with dark mode toggle

## Key Design Decisions

1. **Bubble Tail**: Uses iOS iMessage-style bezier curves via `TelegramBubblePainter`
2. **Colors**: Exact Telegram iOS colors from official theme
3. **Fonts**: System font with Telegram-specific sizes and letter spacing
4. **Architecture**: Base class pattern for code reuse across message types
