import 'package:dio/dio.dart';


class TempleService {
  Future<Map<String, dynamic>> getTemples({required int page}) async {
    try {
      final response = await Dio().get(
        'https://temple.easewin.co/temple-master/get-with-pagination',
        queryParameters: {"page": page, "limit": 10},
      );

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("Exception in get temple service");
      }
    } catch (e) {
      rethrow;
    }
  }
}
