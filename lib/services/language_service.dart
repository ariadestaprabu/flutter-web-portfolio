import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  String _locale = 'en';

  String get locale => _locale;

  String get oppositeLocale => _locale == 'en' ? 'en' : 'id';

  void toggleLanguage() {
    _locale = _locale == 'en' ? 'id' : 'en';
    notifyListeners();
  }
}
