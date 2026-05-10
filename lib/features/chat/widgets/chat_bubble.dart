import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/app_gradients.dart';

class ChatBubble extends StatelessWidget {
  final String text;

  final bool isUser;

  const ChatBubble({super.key, required this.text, required this.isUser});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        padding: const EdgeInsets.all(16),

        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.8,
        ),

        decoration: BoxDecoration(
          gradient: isUser ? AppGradients.primaryGradient : null,

          color: isUser ? null : AppColors.surface,

          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(24),

            topRight: const Radius.circular(24),

            bottomLeft: Radius.circular(isUser ? 24 : 4),

            bottomRight: Radius.circular(isUser ? 4 : 24),
          ),

          border: Border.all(color: AppColors.border),
        ),

        child: MarkdownBody(
          data: text,

          selectable: true,

          styleSheet: MarkdownStyleSheet(
            p: const TextStyle(color: Colors.white, fontSize: 15, height: 1.7),

            code: const TextStyle(color: Colors.cyanAccent),
          ),
        ),
      ),
    );
  }
}
