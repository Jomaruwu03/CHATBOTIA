import '../../core/api_client.dart';
import '../../core/models.dart';

class ChatRepository {
  final ApiClient _api = ApiClient();

  Future<bool> health() => _api.checkHealth();

  Future<String> askQuestion(String question, List<ChatMessage> messages) async {
    try {
      // El backend espera { "message": "...", "history": [...] } en /chat
      final payload = {
        'message': question,
        'history': messages
            .map((m) => {'role': m.role, 'content': m.content})
            .toList(),
      };

      // Dejar que Dio serialice el Map a JSON automáticamente
      final response = await _api.dio.post('/chat', data: payload);

      if (response.statusCode == 200) {
        final data = response.data;

        // Extraer la respuesta en campos comunes
        if (data is Map) {
          if (data.containsKey('message')) return data['message'].toString();
          if (data.containsKey('answer')) return data['answer'].toString();
          if (data.containsKey('reply')) return data['reply'].toString();
        }

        if (data is String) return data;

        return 'Lo siento, no obtuve una respuesta válida del servidor.';
      }

      throw Exception('Respuesta inesperada del servidor: ${response.statusCode}');
    } catch (e) {
      rethrow;
    }
  }
}