import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'chat_controller.dart';
import 'widgets/input_bar.dart';
import 'widgets/message_bubble.dart';
import 'widgets/typing_indicator.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatController>().initializeChat();
    });

    final controller = context.read<ChatController>();
    controller.addListener(_handleControllerChanges);
  }

  @override
  void dispose() {
    context.read<ChatController>().removeListener(_handleControllerChanges);
    _scrollController.dispose();
    super.dispose();
  }

  void _handleControllerChanges() {
    final controller = context.read<ChatController>();

    if (controller.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${controller.error}'), 
          backgroundColor: Colors.red,
        ),
      );
    }
    
    if (controller.messages.isNotEmpty) {
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ChatController>();

    return Scaffold(
      backgroundColor: Colors.grey[50], 
      appBar: AppBar(
        title: Text("Chatbot RAG"), 
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder( 
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              itemCount: controller.messages.length + (controller.isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (controller.isLoading && index == controller.messages.length) {
                 return TypingIndicator();
                }
                final message = controller.messages[index];
                return MessageBubble(message: message); 
              },
            ),
          ),
          InputBar(
            isLoading: controller.isLoading,
            onSend: (text) {
              controller.sendMessage(text);
            },
          ),
        ],
      ),
    );
  }
}