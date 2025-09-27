import 'package:flutter/material.dart';
import 'package:mental/chatbot/chat_view.dart';
// import 'package:mental/chatbot/gemini_chatbot.dart';
import 'package:mental/models/demo_state.dart';


class FirstAidTab extends StatelessWidget {
  final DemoState state;
  const FirstAidTab({super.key, required this.state});
  
  @override
  Widget build(BuildContext context) {
    // return GeminiChatbot(state: state);
    return ChatScreen();
  }
}