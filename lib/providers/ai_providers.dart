
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finanz/services/ai_logic.dart';

class AiState {
  final List<String> messages;
  final bool isLoading;

  AiState({required this.messages, this.isLoading = false});

  AiState copyWith({List<String>? messages, bool? isLoading}) {
    return AiState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AiNotifier extends StateNotifier<AiState> {
  final AiService _aiService;

  AiNotifier(this._aiService) : super(AiState(messages: []));

  Future<void> sendMessage(String message) async {
    state = state.copyWith(isLoading: true, messages: [...state.messages, message]);
    // Add 3 second delay
    await Future.delayed(const Duration(seconds: 2));
    final response = _aiService.getResponse(message);
    state = state.copyWith(isLoading: false, messages: [...state.messages, response]);
  }
}

final aiProvider = StateNotifierProvider<AiNotifier, AiState>((ref) {
  final aiService = ref.read(aiServiceProvider);
  return AiNotifier(aiService);
});
