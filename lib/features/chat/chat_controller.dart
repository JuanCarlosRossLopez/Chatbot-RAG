import 'package:flutter/foundation.dart';
import '../../core/models.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository _repo;

  final List<Message> _messages = [];
  bool _loading = false;
  String? _error;

  ChatController(this._repo);

  List<Message> get messages => List.unmodifiable(_messages);
  bool get loading => _loading;
  String? get error => _error;

  Future<void> send(String text) async {
    if (text.trim().isEmpty || _loading) return;
    _error = null;

    final userMessage = Message(role: Role.user, content: text.trim());
    _messages.add(userMessage);
    notifyListeners();

    // --- Interceptar saludos / frases sociales ---
    final lower = text.toLowerCase();
    final predefined = _checkSmallTalk(lower);
    if (predefined != null) {
      _messages.add(Message(role: Role.assistant, content: predefined));
      notifyListeners();
      return;
    }

    // --- Si no coincide, llamar al backend ---
    _loading = true;
    notifyListeners();

    try {
      final answer = await _repo.ask(text.trim(), _messages);
      _messages.add(Message(role: Role.assistant, content: answer));
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Diccionario de frases comunes -> respuestas estilo asistente de restaurante
  String? _checkSmallTalk(String text) {
    final Map<String, String> smalltalk = {
      "hola":
          "¡Hola! Bienvenido al restaurante. ¿Quieres ver el menú o hacer un pedido?",
      "buenas tardes":
          "¡Muy buenas tardes! Soy tu asistente del restaurante, ¿en qué te ayudo?",
      "buenos días":
          "¡Buenos días! ¿Quieres que te muestre las opciones del desayuno?",
      "buenas noches":
          "¡Buenas noches! ¿Quieres ver lo que tenemos disponible para la cena?",
      "cómo estás":
          "Estoy muy bien, gracias por preguntar. ¿Quieres que te recomiende algo del menú?",
      "gracias": "¡Con gusto! ¿Quieres algo más?",
      "adiós": "¡Hasta luego! Vuelve pronto al restaurante.",
    };

    for (final entry in smalltalk.entries) {
      if (text.contains(entry.key)) {
        return entry.value;
      }
    }
    return null;
  }
}
