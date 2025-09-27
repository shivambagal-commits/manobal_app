import 'package:flutter/material.dart';
import 'chat_model.dart';
import 'dart:async';

class ChatController extends ChangeNotifier {
  final ChatModel _model = ChatModel();
  final List<Map<String, String>> _messages = [
    {'sender': 'bot', 'text': 'Hello! I am Serene. How can I help you today?'}
  ];
  bool _isLoading = false;

  List<Map<String, String>> get messages => _messages;
  bool get isLoading => _isLoading;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // Add the user's message to the list
    _messages.add({'sender': 'user', 'text': text});
    _isLoading = true;
    notifyListeners();

    try {
      // Get bot's response using the model
      final botResponse = await _model.getBotResponse(_messages);

      // Add the bot's response to the list
      _messages.add({'sender': 'bot', 'text': botResponse});
    } catch (e) {
      _messages.add({'sender': 'bot', 'text': 'Error: Unable to connect to the bot.'});
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}