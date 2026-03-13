import 'dart:io';

class InternetChecker {
  static Future<bool> hasInternet() async {
    try {
      final request = await HttpClient()
          .getUrl(Uri.parse('https://www.google.com'))
          .timeout(const Duration(seconds: 3));

      final response = await request.close();
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}