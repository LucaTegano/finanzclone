import 'package:flutter_riverpod/flutter_riverpod.dart';

class AiService {
  String getResponse(String message) {
    return 'Questa è una risposta automatica. Come posso aiutarti con le tue finanze?';
  }
}

// Provide AiService as a singleton
final aiServiceProvider = Provider<AiService>((ref) {
  return AiService();
});
