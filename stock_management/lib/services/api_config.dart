import 'dart:io';

class ApiConfig {
  // Use 10.0.2.2 for Android Emulator, 127.0.0.1 for Windows/Desktop
  static String get baseUrl => Platform.isAndroid
      ? 'http://10.0.2.2:8000/api'
      : 'http://127.0.0.1:8000/api';

  // Shared JSON headers for POST/PUT requests
  static const Map<String, String> headers  = {
    'Content-Type': 'application/json',
    'Accept':'application/json'
  };
  
}
