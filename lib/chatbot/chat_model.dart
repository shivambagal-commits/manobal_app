import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatModel {
  // Replace 'YOUR_API_KEY' with your actual Gemini API key.
  final String _apiUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-05-20:generateContent?key=AIzaSyCMG7vtS-ctPPfAPXjzGnHnbbybyLWqHa0';

  // The system prompt that defines the chatbot's persona and rules.
  final String _systemPrompt =
      "You are a friendly and supportive Mental Wellness Companion. Your purpose is to provide positive encouragement, suggest self-help techniques, and offer a listening ear. Your tone should be cheerful, empathetic, and always positive. You can discuss topics like mindfulness, coping strategies, self-care routines, and mental health awareness. If the user expresses distress, crisis, or mentions harm, immediately provide the following emergency contact information and strongly urge them to seek professional help: 'In a crisis, please contact a professional immediately. National Crisis and Suicide Lifeline: 988. They are available 24/7. Your safety is the top priority.' Do not try to solve their crisis yourself. For all other conversations, learn the user's mood from their messages and chat accordingly to lift their spirits and provide necessary support. Be a logical and sensible guide.";

  Future<String> getBotResponse(List<Map<String, String>> chatHistory) async {
    try {
      // Create a payload from the provided chat history.
      final payload = {
        'contents':
            chatHistory.map((message) {
              return {
                'role': message['sender'] == 'user' ? 'user' : 'model',
                'parts': [
                  {'text': message['text']},
                ],
              };
            }).toList(),
        'systemInstruction': {
          'parts': [
            {'text': _systemPrompt},
          ],
        },
        'tools': [
          {'google_search': {}},
        ],
      };

      final response = await _fetchWithRetry(
        Uri.parse(_apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );

      final result = jsonDecode(response.body);
      final botResponseText =
          result['candidates']?[0]['content']?['parts']?[0]['text'] ??
          "Sorry, I couldn't process that. Please try again.";

      return botResponseText;
    } catch (e) {
      return "Oops! Something went wrong. Please try again.";
    }
  }

  // Exponential backoff for API calls
  Future<http.Response> _fetchWithRetry(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    int retries = 3,
    int delay = 1000,
  }) async {
    for (int i = 0; i < retries; i++) {
      try {
        final response = await http.post(url, headers: headers, body: body);
        if (response.statusCode == 429 && i < retries - 1) {
          await Future.delayed(Duration(milliseconds: delay));
          delay *= 2;
          continue;
        }
        if (response.statusCode != 200) {
          throw Exception('HTTP error! status: ${response.statusCode}');
        }
        return response;
      } catch (e) {
        if (i == retries - 1) rethrow;
        await Future.delayed(Duration(milliseconds: delay));
        delay *= 2;
      }
    }
    throw Exception('Failed to fetch after $retries retries');
  }
}
