class MessageModel {
  final String text;
  final bool isUser;

  MessageModel({required this.text, required this.isUser});

  Map<String, dynamic> toJson() {
    return {'text': text, 'isUser': isUser};
  }

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(text: json['text'], isUser: json['isUser']);
  }
}
