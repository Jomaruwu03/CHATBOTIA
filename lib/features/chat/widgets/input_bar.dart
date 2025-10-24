import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final bool isLoading;
  final Function(String) onSend;

  const InputBar({Key? key, required this.onSend, required this.isLoading})
      : super(key: key);

  @override
  _InputBarState createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final _textController = TextEditingController();

  void _handleSend() {
    final text = _textController.text;
    if (text.isNotEmpty && !widget.isLoading) { 
      widget.onSend(text);
      _textController.clear(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea( 
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          border: Border(top: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _textController,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: "Escribe tu pregunta...",
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                 onSubmitted: widget.isLoading ? null : (_) => _handleSend(),
              ),
            ),
            SizedBox(width: 8),
            IconButton(
              icon: Icon(Icons.send),
              color: Theme.of(context).primaryColor,
              onPressed: widget.isLoading ? null : _handleSend,
            ),
          ],
        ),
      ),
    );
  }
}