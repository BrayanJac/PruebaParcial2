import 'package:flutter/foundation.dart';

class BaseViewmodel extends ChangeNotifier {
  bool isLoading = false;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
