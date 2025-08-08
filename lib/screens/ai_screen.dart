import 'package:flutter/material.dart';
import 'package:finanz/services/ai_logic.dart';
import 'package:finanz/widgets/ai_app_bar.dart';
import 'package:finanz/widgets/message_bubble.dart';
import 'package:finanz/widgets/message_input_field.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final List<String> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final AiService _aiService = AiService();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _messages.add(_controller.text);
        _messages.add(_aiService.getResponse(_controller.text));
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AiAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  return MessageBubble(
                    text: _messages[index],
                    isUserMessage: index % 2 == 0,
                  );
                },
              ),
            ),
            MessageInputField(
              controller: _controller,
              onSendPressed: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}