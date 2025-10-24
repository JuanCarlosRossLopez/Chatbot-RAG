enum Role { user, assistant }

class Message {
  final Role role;
  final String content;

  const Message({required this.role, required this.content});

  Map<String, dynamic> toJson() => {'role': role.name, 'content': content};

  static Message fromJson(Map<String, dynamic> json) {
    final roleStr = json['role'] as String? ?? 'assistant';
    final role = roleStr == 'user' ? Role.user : Role.assistant;
    return Message(role: role, content: json['content'] as String? ?? '');
  }
}

class ChatRequest {
  final String message;
  final List<Message> history;

  ChatRequest({required this.message, required this.history});

  Map<String, dynamic> toJson() => {
    'message': message,
    'history': history.map((m) => m.toJson()).toList(),
  };
}

class ChatResponse {
  final String answer;

  ChatResponse({required this.answer});

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(answer: json['answer'] as String? ?? '');
  }
}
