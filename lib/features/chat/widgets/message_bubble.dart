import 'package:flutter/material.dart';
import '../../../core/models.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  const MessageBubble({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isUser = message.role == 'user'; 
    final _ = Theme.of(context);

    final userColor = Colors.blue[600]; 
    final assistantColor = Colors.white; 
    final userTextColor = Colors.white;
    final assistantTextColor = Colors.black87;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser ? userColor : assistantColor,

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomLeft: isUser ? Radius.circular(18) : Radius.circular(0),
            bottomRight: isUser ? Radius.circular(0) : Radius.circular(18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 3,
              offset: Offset(1, 1),
            )
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        child: Text(
          message.content,
          style: TextStyle(
            color: isUser ? userTextColor : assistantTextColor,
          ),
        ),
      ),
    );
  }
}