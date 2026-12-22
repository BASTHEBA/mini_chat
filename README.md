import 'package:flutter/material.dart';

void main() {
  runApp(const MiniChatApp());
}

// Message model
class ChatMessage {
  final String sender;
  final String english;
  final String telugu;
  final String time;
  bool showTelugu;

  ChatMessage({
    required this.sender,
    required this.english,
    required this.telugu,
    required this.time,
    this.showTelugu = false,
  });

  bool get isMe => sender == 'Me';
}

// Offline English to Telugu dictionary
String translateOffline(String text) {
  final phrases = <String, String>{
    'good morning': 'శుభోదయం',
    'good afternoon': 'శుభ మధ్యాహ్నం',
    'good evening': 'శుభ సాయంత్రం',
    'good night': 'శుభ రాత్రి',
    'how are you': 'మీరు ఎలా ఉన్నారు?',
    'i am fine': 'నేను బాగున్నాను',
    'thank you': 'ధన్యవాదాలు',
    'you are welcome': 'పరవాలేదు',
    'what are you doing': 'మీరు ఏమి చేస్తున్నారు?',
    'where are you': 'మీరు ఎక్కడ ఉన్నారు?',
    'where is your home': 'మీ ఇల్లు ఎక్కడ ఉంది?',
    'i am coming': 'నేను వస్తున్నాను',
    'i love you': 'నేను నిన్ను ప్రేమిస్తున్నాను',
    'see you tomorrow': 'రేపు కలుద్దాం',
    'are you coming to the meeting': 'మీరు సమావేశానికి వస్తున్నారా?',
    'yes i will be there at 10': 'అవును, నేను 10 గంటలకు అక్కడ ఉంటాను',
    'i will call you later': 'నేను మీకు తర్వాత కాల్ చేస్తాను',
    'i am going to college': 'నేను కాలేజీకి వెళ్తున్నాను',
    'what is your name': 'మీ పేరు ఏమిటి?',
    'my name is': 'నా పేరు',
    'goodbye': 'వీడ్కోలు',
    'bye': 'ఉంటాను',
    'sorry': 'క్షమించండి',
    'please': 'దయచేసి',
    'yes': 'అవును',
    'no': 'కాదు',
  };

  final normalized = text.toLowerCase().trim()
      .replaceAll(RegExp(r'[?!.,]+$'), '');

  // Check complete phrase first
  if (phrases.containsKey(normalized)) {
    return phrases[normalized]!;
  }

  // Word-by-word offline translation
  final words = <String, String>{
    'hello': 'హలో',
    'hi': 'హాయ్',
    'i': 'నేను',
    'you': 'మీరు',
    'we': 'మేము',
    'he': 'అతను',
    'she': 'ఆమె',
    'they': 'వారు',
    'am': 'ఉన్నాను',
    'is': 'ఉంది',
    'are': 'ఉన్నారు',
    'was': 'ఉండేది',
    'my': 'నా',
    'your': 'మీ',
    'name': 'పేరు',
    'friend': 'స్నేహితుడు',
    'love': 'ప్రేమ',
    'happy': 'సంతోషంగా',
    'sad': 'బాధగా',
    'good': 'మంచి',
    'bad': 'చెడు',
    'morning': 'ఉదయం',
    'night': 'రాత్రి',
    'today': 'ఈరోజు',
    'tomorrow': 'రేపు',
    'yesterday': 'నిన్న',
    'come': 'రండి',
    'coming': 'వస్తున్నాను',
    'go': 'వెళ్ళు',
    'going': 'వెళ్తున్నాను',
    'eat': 'తిను',
    'food': 'ఆహారం',
    'water': 'నీరు',
    'home': 'ఇల్లు',
    'college': 'కాలేజీ',
    'school': 'పాఠశాల',
    'work': 'పని',
    'meeting': 'సమావేశం',
    'time': 'సమయం',
    'what': 'ఏమి',
    'where': 'ఎక్కడ',
    'when': 'ఎప్పుడు',
    'why': 'ఎందుకు',
    'who': 'ఎవరు',
    'how': 'ఎలా',
    'please': 'దయచేసి',
    'thank': 'ధన్యవాదాలు',
    'sorry': 'క్షమించండి',
    'yes': 'అవును',
    'no': 'కాదు',
    'and': 'మరియు',
    'but': 'కానీ',
    'not': 'కాదు',
    'will': 'చేస్తాను',
    'can': 'చేయగలను',
    'call': 'కాల్',
    'later': 'తర్వాత',
    'there': 'అక్కడ',
    'here': 'ఇక్కడ',
    'fine': 'బాగున్నాను',
    'very': 'చాలా',
    'much': 'ఎక్కువ',
  };

  final tokens = text.split(RegExp(r'(\s+)'));

  return tokens.map((token) {
    if (token.trim().isEmpty) return token;

    final clean = token.toLowerCase()
        .replaceAll(RegExp(r'^[^a-z0-9]+|[^a-z0-9]+$'), '');

    final translated = words[clean];

    if (translated == null) return token;

    final prefix = token.substring(
      0, token.indexOf(clean, 0) < 0 ? 0 : token.toLowerCase().indexOf(clean)
    );

    final suffixStart = token.toLowerCase().indexOf(clean) + clean.length;
    final suffix = token.substring(suffixStart);

    return '$prefix$translated$suffix';
  }).join();
}

// Main application
class MiniChatApp extends StatelessWidget {
  const MiniChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Chat',
      theme: ThemeData.dark(),
      home: const ChatScreen(),
    );
  }
}

// Chat screen
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final scrollController = ScrollController();

  final List<ChatMessage> messages = [
    ChatMessage(
      sender: 'Ravi',
      english: 'Good morning!',
      telugu: 'శుభోదయం!',
      time: '10:00 AM',
    ),
    ChatMessage(
      sender: 'Me',
      english: 'How are you?',
      telugu: 'మీరు ఎలా ఉన్నారు?',
      time: '10:01 AM',
    ),
    ChatMessage(
      sender: 'Ravi',
      english: 'I am fine, thank you.',
      telugu: 'నేను బాగున్నాను, ధన్యవాదాలు.',
      time: '10:02 AM',
    ),
    ChatMessage(
      sender: 'Ravi',
      english: 'Are you coming to the meeting?',
      telugu: 'మీరు సమావేశానికి వస్తున్నారా?',
      time: '10:03 AM',
    ),
    ChatMessage(
      sender: 'Me',
      english: 'Yes, I will be there at 10.',
      telugu: 'అవును, నేను 10 గంటలకు అక్కడ ఉంటాను.',
      time: '10:04 AM',
    ),
  ];

  void sendMessage() {
    final text = controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add(
        ChatMessage(
          sender: 'Me',
          english: text,
          telugu: translateOffline(text),
          time: TimeOfDay.now().format(context),
        ),
      );
    });

    controller.clear();
    scrollToBottom();
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void translateMessage(ChatMessage message) {
    setState(() {
      message.showTelugu = !message.showTelugu;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Chat'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(
                  message: messages[index],
                  onTranslate: () =>
                      translateMessage(messages[index]),
                );
              },
            ),
          ),
          MessageInput(
            controller: controller,
            onSend: sendMessage,
          ),
        ],
      ),
    );
  }
}

// Chat bubble widget
class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final VoidCallback onTranslate;

  const MessageBubble({
    super.key,
    required this.message,
    required this.onTranslate,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 280),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message.isMe
              ? Colors.blue
              : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.showTelugu
                  ? message.telugu
                  : message.english,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 5),
            Text(
              message.time,
              style: const TextStyle(fontSize: 10),
            ),
            TextButton(
              onPressed: onTranslate,
              child: Text(
                message.showTelugu
                    ? 'Show English'
                    : 'Translate to Telugu',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Message input widget
class MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const MessageInput({
    super.key,
    required this.controller,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => onSend(),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: onSend,
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }
}
