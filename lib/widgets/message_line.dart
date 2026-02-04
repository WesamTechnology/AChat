import 'package:flutter/material.dart';

class MessageLine extends StatelessWidget {
  const MessageLine({this.text, this.sender, required this.isMe, super.key});

  final String? text;

  final String? sender;

  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          Text(
            "$sender",
            style: TextStyle(fontSize: 12, color: Colors.black45),
          ),
          Material(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: !isMe ? Radius.circular(20) : Radius.circular(0),
              bottomRight: !isMe ? Radius.circular(0) : Radius.circular(20),
            ),
            elevation: 2,
            color: isMe ? Colors.blue[600] : Colors.grey[200],
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Text(
                "$text",
                style: TextStyle(
                  fontSize: 15,
                  color: isMe ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
