import 'dart:convert';

import 'package:http/http.dart' as http;

class FoodImageService {
  FoodImageService._();

  static final FoodImageService instance = FoodImageService._();

  final Map<String, Future<String?>> _imageCache = {};

  Future<String?> fetchImageUrl(String category) {
    return _imageCache.putIfAbsent(category, () async {
      final uri = Uri.parse('https://foodish-api.com/api/images/$category');
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        return null;
      }

      final body = jsonDecode(response.body);
      if (body is Map<String, dynamic>) {
        return body['image'] as String?;
      }

      return null;
    });
  }
}
