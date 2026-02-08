import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CounterProvider extends ChangeNotifier {
  int _count = 0;
  
  CounterProvider() {
    _loadCounter();
  }
  
  int get count => _count;
  
  void increment() {
    _count++;
    _saveCounter();
    notifyListeners();
  }
  
  Future<void> _loadCounter() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _count = prefs.getInt('counter_value') ?? 0;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading counter: $e');
      }
    }
  }
  
  Future<void> _saveCounter() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('counter_value', _count);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving counter: $e');
      }
    }
  }
  
  Future<void> resetCounter() async {
    _count = 0;
    await _saveCounter();
    notifyListeners();
  }
}