// lib/services/api_service.dart
import 'dart:io';
import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/prediction_result.dart';

class ApiService {
  static const String baseUrl = "https://api-fish-ia-final.onrender.com";

  static Future<PredictionResult> predictFish(File imageFile) async {
    final uri = Uri.parse('$baseUrl/predict-fish');

    final request = http.MultipartRequest('POST', uri)
      ..files.add(
        await http.MultipartFile.fromPath('file', imageFile.path),
      );

    final streamed = await request.send();
    final response = await http.Response.fromStream(streamed);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return PredictionResult.fromJson(data);
    } else {
      throw Exception(
          'Error del servidor: ${response.statusCode} - ${response.body}');
    }
  }
}
