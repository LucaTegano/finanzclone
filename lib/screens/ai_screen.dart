import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finanz/providers/ai_providers.dart';
import 'package:finanz/widgets/ai_app_bar.dart';
import 'package:finanz/widgets/message_bubble.dart';
import 'package:finanz/widgets/message_input_field.dart';
import 'package:finanz/widgets/ai_loading_indicator.dart';
import 'package:finanz/widgets/ai_message.dart';

class AiScreen extends ConsumerWidget {
  const AiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aiState = ref.watch(aiProvider);
    final aiNotifier = ref.read(aiProvider.notifier);
    final TextEditingController controller = TextEditingController();

    void sendMessage() {
      if (controller.text.trim().isNotEmpty) {
        aiNotifier.sendMessage(controller.text.trim());
        controller.clear();
        FocusScope.of(context).unfocus();
      }
    }

    return Scaffold(
      appBar: const AiAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(16.0),
                itemCount: aiState.messages.length + (aiState.isLoading ? 1 : 0),
                itemBuilder: (context, index) {
                  // If we are loading and this is the first item in the reversed list, show the indicator.
                  if (aiState.isLoading && index == 0) {
                    return const AiLoadingIndicator();
                  }

                  // --- THE FIX IS HERE ---
                  // We calculate a new index for the messages list that accounts for the loading indicator's offset.
                  final messageIndex = index - (aiState.isLoading ? 1 : 0);
                  
                  // Now use this corrected index to get the message from the original list.
                  final reversedIndex = aiState.messages.length - 1 - messageIndex;
                  // --- END OF FIX ---

                  // This check prevents any potential out-of-bounds access if logic were to fail.
                  if (reversedIndex < 0 || reversedIndex >= aiState.messages.length) {
                    return const SizedBox.shrink(); // Render nothing if index is invalid
                  }

                  final message = aiState.messages[reversedIndex];
                  final isUserMessage = reversedIndex % 2 == 0;

                  if (isUserMessage) {
                    return MessageBubble(
                      text: message,
                      isUserMessage: true,
                    );
                  } else {
                    return AiMessage(text: message);
                  }
                },
              ),
            ),
            MessageInputField(
              controller: controller,
              onSendPressed: sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}