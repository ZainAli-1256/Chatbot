import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../providers/chat_provider.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input_field.dart';
import '../widgets/drawer_history.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ChatProvider>(context);

    return Scaffold(
      drawer: const DrawerHistory(),
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Code AI Assistant"),
      ),
      body: Column(
        children: [
          Expanded(
            child: provider.currentChat.messages.isEmpty
                ? const Center(
                    child: Text(
                      "Start your coding journey 🚀",
                      style: TextStyle(color: Colors.white70, fontSize: 20),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: provider.currentChat.messages.length,
                    itemBuilder: (_, index) {
                      final message = provider.currentChat.messages[index];
                      return ChatBubble(
                        text: message.text,
                        isUser: message.isUser,
                      );
                    },
                  ),
          ),
          if (provider.isLoading)
            const Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),
          ChatInputField(
            controller: controller,
            onSend: () async {
              final text = controller.text;
              controller.clear();
              await provider.sendMessage(text);
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
