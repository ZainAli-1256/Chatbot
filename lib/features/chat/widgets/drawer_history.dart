import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/chat_provider.dart';

class DrawerHistory extends StatelessWidget {
  const DrawerHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ChatProvider>(context);

    return Drawer(
      child: Container(
        color: const Color(0xff0B1020),
        child: Column(
          children: [
            const SizedBox(height: 60),
            ElevatedButton(
              onPressed: () {
                provider.createNewChat();
                Navigator.pop(context);
              },
              child: const Text("New Chat"),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: provider.chats.length,
                itemBuilder: (_, index) {
                  final chat = provider.chats[index];

                  return ListTile(
                    title: Text(
                      chat.title,
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () {
                      provider.switchChat(index);
                      Navigator.pop(context);
                    },
                    trailing: IconButton(
                      onPressed: () {
                        provider.deleteChat(index);
                      },
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
