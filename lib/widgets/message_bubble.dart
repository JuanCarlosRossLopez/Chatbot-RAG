import 'package:flutter/material.dart';
import '../core/models.dart';

class MessageBubble extends StatelessWidget {
  final Role role;
  final String content;

  const MessageBubble({super.key, required this.role, required this.content});

  @override
  Widget build(BuildContext context) {
    final isUser = role == Role.user;

    final bubbleColor = isUser
        ? Theme.of(context).colorScheme.primary
        : Colors.grey.shade200;
    final textColor = isUser ? Colors.white : Colors.black87;

    final avatar = CircleAvatar(
      backgroundColor: isUser ? Colors.blue : Colors.green,
      child: Icon(
        isUser ? Icons.person : Icons.restaurant_menu,
        color: Colors.white,
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (!isUser) avatar, // avatar del asistente a la izquierda
          if (!isUser) const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                ),
              ),
              child: Text(
                content,
                style: TextStyle(color: textColor, fontSize: 15),
              ),
            ),
          ),
          if (isUser) const SizedBox(width: 8),
          if (isUser) avatar, // avatar del usuario a la derecha
        ],
      ),
    );
  }
}
