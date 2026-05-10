import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';

class AIService {
  Future<String> sendMessage(String message) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConstants.baseUrl),
        headers: {
          'Authorization': 'Bearer ${ApiConstants.apiKey.trim()}',
          'Content-Type': 'application/json',
          'HTTP-Referer': 'http://localhost',
          'X-Title': 'Code AI Chat',
        },
        body: jsonEncode({
          // Fixed: Ab yeh direct ApiConstants se model pick karega
          'model': ApiConstants.model,

          'messages': [
            {
              'role': 'system',
              'content': '''
You are a coding assistant only.

Rules:
- Only answer coding questions
- Reject non programming questions
- Keep answers simple
- Beginner friendly
''',
            },
            {'role': 'user', 'content': message},
          ],
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        return data['error']?['message'] ?? 'API Error';
      }

      return data['choices'][0]['message']['content'];
    } catch (e) {
      return 'Error: $e';
    }
  }
}
