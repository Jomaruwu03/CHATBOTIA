import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient()
      : dio = Dio(BaseOptions(
          baseUrl: 'http://127.0.0.1:8080',
          connectTimeout: Duration(seconds: 15),
          receiveTimeout: Duration(seconds: 15),
        ));
        
Future<bool> checkHealth() async {
    try {
      final response = await dio.get('/health');
      // Verifica que la respuesta sea 200 y el status sea "ok"
      return response.statusCode == 200 && response.data['status'] == 'ok';
    } catch (e) {
      // Si hay cualquier error (conexión, timeout, etc.), retorna falso
      return false;
    }
  }
}