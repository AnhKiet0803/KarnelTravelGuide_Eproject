import 'package:flutter/foundation.dart';
import '../../../models/feedback_item.dart';
import '../../../services/public_service.dart';

class InfoProvider extends ChangeNotifier {
  InfoProvider(this._publicService);

  final PublicService _publicService;

  List<FeedbackItem> _feedbacks = const [];
  bool _isLoadingFeedbacks = false;
  bool _isSubmitting = false;
  String? _error;

  List<FeedbackItem> get feedbacks => _feedbacks;
  bool get isLoadingFeedbacks => _isLoadingFeedbacks;
  bool get isSubmitting => _isSubmitting;
  String? get error => _error;

  Future<void> loadFeedbacks({String? targetType, int? targetId}) async {
    _isLoadingFeedbacks = true;
    _error = null;
    notifyListeners();

    try {
      _feedbacks = await _publicService.getApprovedFeedbacks(
        targetType: targetType,
        targetId: targetId,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoadingFeedbacks = false;
      notifyListeners();
    }
  }

  Future<bool> submitContact({
    required String fullName,
    required String email,
    String? phone,
    String? subject,
    required String message,
  }) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      await _publicService.sendContact(
        fullName: fullName,
        email: email,
        phone: phone,
        subject: subject,
        message: message,
      );
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<bool> submitFeedback({
    String targetType = 'GENERAL',
    int? targetId,
    required String fullName,
    required String email,
    required int rating,
    String? title,
    required String content,
  }) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      await _publicService.sendFeedback(
        targetType: targetType,
        targetId: targetId,
        fullName: fullName,
        email: email,
        rating: rating,
        title: title,
        content: content,
      );
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
