import 'package:dio/dio.dart';
import 'product_model.dart';

class DioService {
  final Dio _dio = Dio();
  static const String baseUrl = "https://dummyjson.com/products";

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dio.get(baseUrl);

      if (response.statusCode == 200) {
        List<dynamic> data = response.data['products'];

        return data.map((item) => ProductModel.fromJson(item)).toList();
      } else {
        throw Exception("Failed to load products");
      }
    } on DioException catch (e) {
      throw Exception("Dio Error: ${e.message}");
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
