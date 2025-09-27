import 'package:flutter/material.dart';

class ChatMessage {
  final bool fromBot;
  String text;
  ChatMessage({required this.fromBot, required this.text});
}

class ChatBubble extends StatelessWidget {
  final ChatMessage msg;
  const ChatBubble({super.key, required this.msg});
  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    final bg = msg.fromBot ? Theme.of(context).colorScheme.surfaceContainerHighest : Theme.of(context).colorScheme.primary.withOpacity(0.1);
    final align = msg.fromBot ? Alignment.centerLeft : Alignment.centerRight;
    final radius = msg.fromBot
        ? const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
            bottomRight: Radius.circular(16),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(4),
          );
    return Align(
      alignment: align,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 320),
        decoration: BoxDecoration(color: bg, borderRadius: radius),
        child: Text(msg.text),
      ),
    );
  }
}