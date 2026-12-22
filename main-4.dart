import 'package:flutter/material.dart';

void main() {
  runApp(const MiniChatApp());
}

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

// Offline phrase dictionary. Unknown words are kept in English.
String translateOffline(String text) {
  const phrases = <String, String>{
    'good morning': 'శుభోదయం!',
    'good afternoon': 'శుభ మధ్యాహ్నం',
    'good evening': 'శుభ సాయంత్రం',
    'good night': 'శుభ రాత్రి',
    'how are you': 'మీరు ఎలా ఉన్నారు?',
    'i am fine': 'నేను బాగున్నాను',
    'i am fine thank you': 'నేను బాగున్నాను, ధన్యవాదాలు.',
    'thank you': 'ధన్యవాదాలు',
    'you are welcome': 'పరవాలేదు',
    'what are you doing': 'మీరు ఏమి చేస్తున్నారు?',
    'where are you': 'మీరు ఎక్కడ ఉన్నారు?',
    'i am coming': 'నేను వస్తున్నాను',
    'i love you': 'నేను నిన్ను ప్రేమిస్తున్నాను',
    'see you tomorrow': 'రేపు కలుద్దాం',
    'are you coming to the meeting': 'మీరు సమావేశానికి వస్తున్నారా?',
    'yes i will be there at 10': 'అవును, నేను 10 గంటలకు అక్కడ ఉంటాను.',
    'i will call you later': 'నేను మీకు తర్వాత కాల్ చేస్తాను',
    'what is your name': 'మీ పేరు ఏమిటి?',
    'goodbye': 'వీడ్కోలు',
    'bye': 'ఉంటాను',
    'sorry': 'క్షమించండి',
    'please': 'దయచేసి',
    'yes': 'అవును',
    'no': 'కాదు',
    'hello': 'హలో',
    'hi': 'హాయ్',
  };

  final normalized = text
      .toLowerCase()
      .trim()
      .replaceAll(RegExp(r'[?!.,]+$'), '');

  if (phrases.containsKey(normalized)) {
    return phrases[normalized]!;
  }

  const words = <String, String>{
    'i': 'నేను',
    'you': 'మీరు',
    'my': 'నా',
    'your': 'మీ',
    'name': 'పేరు',
    'friend': 'స్నేహితుడు',
    'good': 'మంచి',
    'morning': 'ఉదయం',
    'today': 'ఈరోజు',
    'tomorrow': 'రేపు',
    'come': 'రండి',
    'coming': 'వస్తున్నాను',
    'go': 'వెళ్ళు',
    'going': 'వెళ్తున్నాను',
    'food': 'ఆహారం',
    'water': 'నీరు',
    'home': 'ఇల్లు',
    'college': 'కాలేజీ',
    'meeting': 'సమావేశం',
    'time': 'సమయం',
    'what': 'ఏమి',
    'where': 'ఎక్కడ',
    'when': 'ఎప్పుడు',
    'why': 'ఎందుకు',
    'who': 'ఎవరు',
    'how': 'ఎలా',
    'thank': 'ధన్యవాదాలు',
    'sorry': 'క్షమించండి',
    'yes': 'అవును',
    'no': 'కాదు',
    'fine': 'బాగున్నాను',
    'happy': 'సంతోషంగా',
  };

  return text.replaceAllMapped(
    RegExp(r"[A-Za-z']+"),
    (match) => words[match.group(0)!.toLowerCase()] ?? match.group(0)!,
  );
}

// This creates simple demo replies locally. It is not a real person or AI service.
String createRaviReply(String userText) {
  final text = userText.toLowerCase();

  if (text.contains('good morning')) return 'Good morning! How are you?';
  if (text.contains('hello') || text == 'hi' || text.startsWith('hi ')) {
    return 'Hello! How are you?';
  }
  if (text.contains('how are you')) return 'I am fine, thank you.';
  if (text.contains('thank')) return 'You are welcome!';
  if (text.contains('meeting')) return 'Yes, I will be there.';
  if (text.contains('where')) return 'I am at home.';
  if (text.contains('what are you doing')) return 'I am working right now.';
  if (text.contains('bye') || text.contains('goodbye')) {
    return 'Goodbye! Talk to you soon.';
  }
  return 'Thanks for your message! Tell me more.';
}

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

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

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

  String currentTime() => TimeOfDay.now().format(context);

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(
        ChatMessage(
          sender: 'Me',
          english: text,
          telugu: translateOffline(text),
          time: currentTime(),
        ),
      );
    });

    controller.clear();
    scrollToBottom();

    // Add an automatic offline demo reply from Ravi.
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;

      final reply = createRaviReply(text);
      setState(() {
        messages.add(
          ChatMessage(
            sender: 'Ravi',
            english: reply,
            telugu: translateOffline(reply),
            time: currentTime(),
          ),
        );
      });
      scrollToBottom();
    });
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;

      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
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
                final message = messages[index];
                return MessageBubble(
                  message: message,
                  onTranslate: () => translateMessage(message),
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
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 280),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message.isMe ? Colors.blue : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.showTelugu ? message.telugu : message.english,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 5),
            Text(message.time, style: const TextStyle(fontSize: 10)),
            TextButton(
              onPressed: onTranslate,
              child: Text(
                message.showTelugu ? 'Show English' : 'Translate to Telugu',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
