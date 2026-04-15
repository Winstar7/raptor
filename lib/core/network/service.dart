import 'package:dio/dio.dart';

import '../models/credit_model.dart';


class CreditService {
  final Dio _dio = Dio();
  final String baseUrl = "https://credits-api-owmz.onrender.com";


  Future<CreditModel> getCredits(String userId) async {
    try {
      final response = await _dio.get("$baseUrl/credits/$userId");
      return CreditModel.fromJson(response.data);
    } catch (e) {
      throw Exception("Failed to fetch credits");
    }
  }

 
  Future<String> useCredits(String userId, int creditsUsed) async {
    try {
      final response = await _dio.post(
        "$baseUrl/use-credits",
        data: {
          "user_id": userId,
          "credits_used": creditsUsed,
        },
      );

      return response.data['message'];
    } on DioException catch (e) {
      return e.response?.data['error'] ?? "Something went wrong";
    }
  }
}