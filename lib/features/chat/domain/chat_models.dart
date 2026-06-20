/// Mô hình chat (mock cục bộ — chưa có backend).
class ChatMessage {
  const ChatMessage(this.text, {this.fromMe = false});
  final String text;
  final bool fromMe;
}

class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.lastMessage,
    this.unread = false,
    this.messages = const [],
  });

  final String id;
  final String name;
  final String avatarUrl;
  final String lastMessage;
  final bool unread;
  final List<ChatMessage> messages;
}

/// Hội thoại mẫu — dữ liệu tĩnh để demo giao diện.
const sampleConversations = <ChatConversation>[
  ChatConversation(
    id: 'opeyemi',
    name: 'Opeyemi',
    avatarUrl: 'https://picsum.photos/seed/opeyemi/100',
    lastMessage: 'Looking forward to that.',
    unread: true,
    messages: [
      ChatMessage('Hi Shefty, How are you doing?'),
      ChatMessage("I'm doing great, thanks for asking.", fromMe: true),
      ChatMessage('Anything fun for the day ?'),
      ChatMessage('Sure, heading to the beach in few minutes. You ?',
          fromMe: true),
      ChatMessage("Sounds good... that's exactly my plan, shall we meet up at 5pm ?"),
      ChatMessage("Perfect. I'll give you a call soon so we could talk better.",
          fromMe: true),
      ChatMessage('Looking forward to that.'),
    ],
  ),
  ChatConversation(
    id: 'abisola',
    name: 'Abisola',
    avatarUrl: 'https://picsum.photos/seed/abisola/100',
    lastMessage: 'Can we meet again ? i had a nice time.',
    unread: true,
  ),
  ChatConversation(
    id: 'abake',
    name: 'Abake',
    avatarUrl: 'https://picsum.photos/seed/abake/100',
    lastMessage: 'Booking and Checking-in was awesome.',
    unread: true,
  ),
  ChatConversation(
    id: 'breezie',
    name: 'Breezie',
    avatarUrl: 'https://picsum.photos/seed/breezie/100',
    lastMessage: 'Room service makes so much sense.',
    unread: true,
  ),
  ChatConversation(
    id: 'shefty',
    name: 'Shefty',
    avatarUrl: 'https://picsum.photos/seed/shefty/100',
    lastMessage: 'Can we have lunch together?',
  ),
  ChatConversation(
    id: 'roffy',
    name: 'Roffy',
    avatarUrl: 'https://picsum.photos/seed/roffy/100',
    lastMessage: 'Payment was so easy and secured.',
  ),
  ChatConversation(
    id: 'omowunmi',
    name: 'Omowunmi',
    avatarUrl: 'https://picsum.photos/seed/omowunmi/100',
    lastMessage: 'It was awesome meeting with you guys.',
  ),
  ChatConversation(
    id: 'adeshina',
    name: 'Adeshina',
    avatarUrl: 'https://picsum.photos/seed/adeshina/100',
    lastMessage: 'I will be meeting you at the pool later today.',
  ),
  ChatConversation(
    id: 'anike',
    name: 'Anike',
    avatarUrl: 'https://picsum.photos/seed/anike/100',
    lastMessage: 'So when are you visiting London ?',
  ),
];
