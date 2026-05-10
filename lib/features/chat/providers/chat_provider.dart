import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../data/models/chat_session_model.dart';
import '../../../data/models/message_model.dart';
import '../../../data/services/ai_service.dart';

class ChatProvider extends ChangeNotifier {
  final AIService _aiService = AIService();

  final List<ChatSessionModel> chats = [];

  int currentChatIndex = 0;

  bool isLoading = false;

  ChatProvider() {
    createNewChat();
  }

  ChatSessionModel get currentChat => chats[currentChatIndex];

  void createNewChat() {
    chats.insert(
      0,

      ChatSessionModel(id: const Uuid().v4(), title: "New Chat", messages: []),
    );

    currentChatIndex = 0;

    notifyListeners();
  }

  void switchChat(int index) {
    currentChatIndex = index;

    notifyListeners();
  }

  void deleteChat(int index) {
    chats.removeAt(index);

    if (chats.isEmpty) {
      createNewChat();
    }

    currentChatIndex = 0;

    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    currentChat.messages.add(MessageModel(text: text, isUser: true));

    isLoading = true;

    notifyListeners();

    final response = await _aiService.sendMessage(text);

    currentChat.messages.add(MessageModel(text: response, isUser: false));

    currentChat.title = text;

    isLoading = false;

    notifyListeners();
  }
}
