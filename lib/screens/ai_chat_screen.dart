import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AIChatScreen extends StatefulWidget {
  static const String screenRoute = 'ai_chat_screen';

  const AIChatScreen({super.key});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    // رسالة ترحيبية
    Future.delayed(Duration.zero, () {
      setState(() {
        _messages.add({
          'text':
              'أهلاً بك! أنا مساعدك الذكي المتصل بالإنترنت. 🌍\nأعمل بمجانية كاملة وبدون أي قيود! ماذا تريد أن تعرف؟',
          'isUser': false,
        });
      });
    });
  }

  Future<void> _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    final userMessage = _controller.text.trim();
    setState(() {
      _messages.add({'text': userMessage, 'isUser': true});
      _isTyping = true;
    });
    _controller.clear();

    try {

      final encodedMessage = Uri.encodeComponent(userMessage);
      final url = Uri.parse('https://text.pollinations.ai/$encodedMessage');

      final response = await http.get(url);

      if (response.statusCode == 200) {

        final aiResponse = utf8.decode(response.bodyBytes);

        setState(() {
          _isTyping = false;
          _messages.add({'text': aiResponse, 'isUser': false});
        });
      } else {
        throw Exception('Failed to load response');
      }
    } catch (e) {
      setState(() {
        _isTyping = false;
        _messages.add({
          'text':
              "عذراً، حدث خطأ في الاتصال بالخادم.\nتأكد من اتصالك بالإنترنت.",
          'isUser': false,
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green[600],
        title: Row(
          children: [
            Icon(Icons.smart_toy, color: Colors.white),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "المساعد الذكي",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "Online & Free ⚡",
                  style: TextStyle(color: Colors.greenAccent, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true, // Start from bottom
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                // Adjust index for reverse and typing indicator
                final listIndex =
                    _messages.length - 1 - (index - (_isTyping ? 1 : 0));

                if (_isTyping && index == 0) {
                  return _buildTypingIndicator();
                }

                final message = _messages[listIndex];
                final isUser = message['isUser'];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 10,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        isUser
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                    children: [
                      Material(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                          bottomLeft:
                              isUser ? Radius.circular(20) : Radius.circular(0),
                          bottomRight:
                              isUser ? Radius.circular(0) : Radius.circular(20),
                        ),
                        elevation: 2,
                        color: isUser ? Colors.blue[600] : Colors.grey[200],
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          child: Text(
                            message['text'],
                            style: TextStyle(
                              color: isUser ? Colors.white : Colors.black87,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: Offset(0, -3),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: InputDecoration(
                      hintText: "أكتب رسالتك هنا...",
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.blue[600],
                  radius: 22,
                  child: IconButton(
                    icon: Icon(Icons.send, color: Colors.white, size: 20),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 40,
            height: 20,
            child: Center(
              child: Text(
                "...",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.grey[400],
                  height: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
