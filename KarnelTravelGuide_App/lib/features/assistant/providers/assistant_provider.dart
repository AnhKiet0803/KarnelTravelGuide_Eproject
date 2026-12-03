import 'package:flutter/foundation.dart';
import '../../../core/storage/local_storage.dart';
import '../../../models/ai_models.dart';
import '../../../services/ai_service.dart';

class AssistantProvider extends ChangeNotifier {
  AssistantProvider({
    required this._aiService,
    required this._localStorage,
  });

  final AiService _aiService;
  final LocalStorage _localStorage;

  final List<AssistantMessage> _messages = [
    const AssistantMessage(
      isUser: false,
      text:
          'Hello! I am your Karnel AI Travel Assistant. Ask me about destinations, guided tours, 5-star resorts, transport schedules, active promo codes, or your bookings.',
    ),
  ];

  List<AiRecommendationItem> _starterRecs = const [];
  bool _isSending = false;
  bool _loadedStarters = false;

  List<AssistantMessage> get messages => List.unmodifiable(_messages);
  List<AiRecommendationItem> get starterRecs => _starterRecs;
  bool get isSending => _isSending;

  Future<void> loadStarterRecommendations() async {
    if (_loadedStarters) return;
    _loadedStarters = true;
    try {
      final recent = await _localStorage.getRecentlyViewed();
      _starterRecs = await _aiService.getRecommendations(
        recentlyViewed: recent,
        count: 3,
      );
      notifyListeners();
    } catch (_) {}
  }

  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _isSending) return;

    _messages.add(AssistantMessage(isUser: true, text: trimmed));
    _isSending = true;
    notifyListeners();

    try {
      final reply = await _aiService.askAssistant(trimmed);
      _messages.add(reply);
    } catch (e) {
      _messages.add(
        AssistantMessage(
          isUser: false,
          text: 'Sorry, I encountered a connection issue: $e',
          isError: true,
        ),
      );
    } finally {
      _isSending = false;
      notifyListeners();
    }
  }

  void resetChat() {
    _messages
      ..clear()
      ..add(
        const AssistantMessage(
          isUser: false,
          text:
              'New conversation started! How can I help you plan your Vietnam journey today?',
        ),
      );
    notifyListeners();
  }
}
