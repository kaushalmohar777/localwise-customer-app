import 'package:flutter/foundation.dart';

class Logger {
  static const bool _isDebug = true; // Set to false in production

  static void log(String message) {
    if (_isDebug) {
      if (kDebugMode) {
        print('[DEBUG] $message');
      }
    }
  }

  static void error(String message) {
    if (kDebugMode) {
      print('[ERROR] $message');
    }
  }

  static void info(String message) {
    if (_isDebug) {
      if (kDebugMode) {
        print('[INFO] $message');
      }
    }
  }

  static void warning(String message) {
    if (_isDebug) {
      if (kDebugMode) {
        print('[WARNING] $message');
      }
    }
  }
}
