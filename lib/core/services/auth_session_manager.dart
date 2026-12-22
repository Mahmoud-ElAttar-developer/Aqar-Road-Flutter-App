import 'dart:async';

class AuthSessionManager {
  final StreamController<void> _sessionExpiredController =
      StreamController<void>.broadcast();

  bool _expirationNotified = false;

  Stream<void> get onSessionExpired => _sessionExpiredController.stream;

  void notifySessionExpired() {
    if (_expirationNotified) return;

    _expirationNotified = true;
    _sessionExpiredController.add(null);
  }

  void markSessionActive() {
    _expirationNotified = false;
  }
}
