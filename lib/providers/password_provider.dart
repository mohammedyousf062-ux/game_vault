import 'package:flutter/foundation.dart';

/// Show / hide state of one password field.
class PasswordProvider extends ChangeNotifier {
  bool hidden = true;

  void toggle() {
    hidden = !hidden;
    notifyListeners();
  }
}
