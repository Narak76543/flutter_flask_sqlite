import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService(String baseUrl)
      : _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    headers: {'Content-Type': 'application/json'},
  ));

  Future<List<Map<String, dynamic>>> fetchFacts() async {
    final res = await _dio.get('/api/facts');
    final raw = Map<String, dynamic>.from(res.data);
    return raw.values.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  Future<Map<String, dynamic>> recommend({
    required Map<String, bool> answers,
    required String name,
    required String email,
  }) async {
    final res = await _dio.post('/api/recommend', data: {
      "answers": answers,
      "user_info": {"name": name, "email": email}
    });
    return Map<String, dynamic>.from(res.data);
  }
}
