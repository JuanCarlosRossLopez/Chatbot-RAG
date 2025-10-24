import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/api_client.dart';
import 'features/chat/chat_repository.dart';
import 'features/chat/chat_controller.dart';
import 'features/chat/chat_screen.dart';

void main() {
  runApp(const RAGChatApp());
}

class RAGChatApp extends StatelessWidget {
  const RAGChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiClient>(create: (_) => ApiClient()),
        ProxyProvider<ApiClient, ChatRepository>(
          update: (_, client, __) => ChatRepository(client),
        ),
        ChangeNotifierProvider<ChatController>(
          create: (context) => ChatController(
            ChatRepository(Provider.of<ApiClient>(context, listen: false)),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Chatbot RAG',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2F7CF6)),
          useMaterial3: true,
        ),
        home: const ChatScreen(),
      ),
    );
  }
}
