

import 'package:alhekmah/view/createaccount/auth_model.dart';
import 'package:dio/dio.dart';

class AuthService {
  
  final Dio _dio;

  AuthService (this._dio,);

  Future<Map<String, dynamic>> signup(AuthSignUpModel authModel) async {
    try {
      print("Sending data to server: ${authModel.toJson()}");
      final response = await _dio.post(
        '/auth/register', 
        data: authModel.toJson(),
      );

    print("Response from server: ${response.data}");
      if (response.statusCode == 200 && response.data is Map) {
        
        return response.data as Map<String, dynamic>;
      } else {
        
        throw Exception('Unexpected response format or status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      print("🔥🔥 Dio exception: ${e.response?.data} 🔥🔥");
      throw Exception('Failed to log in: ${e.message}');
    } catch (e) {
      
      throw Exception('An unknown error occurred: $e');
    }
  }

}
