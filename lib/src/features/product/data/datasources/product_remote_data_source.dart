import 'package:dio/dio.dart';
import 'package:flutter_assignment/src/core/constants/api_constants.dart';
import 'package:flutter_assignment/src/features/product/data/models/product_model.dart';

class ProductRemoteDataSource {
  const ProductRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<ProductModel>> getProducts() async {
    final Response<dynamic> response = await _dio.get(ApiConstants.products);
    final Map<String, dynamic> data = response.data as Map<String, dynamic>;
    final List<dynamic> products = data['products'] as List<dynamic>? ?? <dynamic>[];
    return products
        .map((dynamic json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<ProductModel> getProductById(int id) async {
    final Response<dynamic> response = await _dio.get('${ApiConstants.products}/$id');
    return ProductModel.fromJson(response.data as Map<String, dynamic>);
  }
}
