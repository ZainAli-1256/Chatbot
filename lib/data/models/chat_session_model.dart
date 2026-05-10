import 'message_model.dart';

class ChatSessionModel {
  final String id;

  String title;

  List<MessageModel> messages;

  ChatSessionModel({
    required this.id,
    required this.title,
    required this.messages,
  });
}
