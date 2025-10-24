import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/message_bubble.dart';
import '../../widgets/input_bar.dart';
import '../../widgets/typing_indicator.dart';
import 'chat_controller.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ChatController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final err = controller.error;
      if (err != null && err.isNotEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(err)));
        controller.clearError();
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Chatbot RAG')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(12),
                reverse: false,
                itemCount:
                    controller.messages.length + (controller.loading ? 1 : 0),
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final isTypingRow =
                      controller.loading && index == controller.messages.length;
                  if (isTypingRow) return const TypingIndicator();

                  final msg = controller.messages[index];
                  return MessageBubble(role: msg.role, content: msg.content);
                },
              ),
            ),
            InputBar(
              onSend: (text) => context.read<ChatController>().send(text),
              enabled: !controller.loading,
            ),
          ],
        ),
      ),
    );
  }
}
