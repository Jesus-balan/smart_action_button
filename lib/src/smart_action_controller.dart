import 'package:flutter/foundation.dart';

class SmartActionController extends ChangeNotifier {
  bool _loading = false;

  bool get isLoading => _loading;

  void startLoading() {
    if (_loading) return;
    _loading = true;
    notifyListeners();
  }

  void stopLoading() {
    if (!_loading) return;
    _loading = false;
    notifyListeners();
  }

  void reset() {
    _loading = false;
    notifyListeners();
  }
}