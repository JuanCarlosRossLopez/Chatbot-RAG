import 'package:dio/dio.dart';
import '../../core/api_client.dart';
import '../../core/models.dart';

class ChatRepository {
  final ApiClient _client;

  ChatRepository(this._client);

  Future<String> ask(String message, List<Message> history) async {
    final payload = ChatRequest(message: message, history: history).toJson();
    try {
      final res = await _client.dio.post('/chat', data: payload);
      final data = res.data is Map<String, dynamic>
          ? res.data
          : res.data as Map<String, dynamic>;
      final chatRes = ChatResponse.fromJson(data);
      return chatRes.answer;
    } on DioException catch (e) {
      final msg = e.response?.data is Map<String, dynamic>
          ? (e.response?.data['detail'] ?? 'Error en la solicitud')
          : 'Error de conexión';
      throw Exception(msg);
    } catch (_) {
      throw Exception('Error inesperado al procesar la respuesta');
    }
  }

  Future<bool> health() async {
    try {
      final res = await _client.dio.get('/health');
      return res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
