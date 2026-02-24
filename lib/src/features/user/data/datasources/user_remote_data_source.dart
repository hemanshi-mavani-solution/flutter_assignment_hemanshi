import 'package:dio/dio.dart';
import 'package:flutter_assignment/src/core/constants/api_constants.dart';
import 'package:flutter_assignment/src/features/user/data/models/user_model.dart';

class UserRemoteDataSource {
  const UserRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<UserModel>> getUsers() async {
    final Response<dynamic> response = await _dio.get(ApiConstants.users);
    final Map<String, dynamic> data = response.data as Map<String, dynamic>;
    final List<dynamic> users = data['users'] as List<dynamic>? ?? <dynamic>[];
    return users
        .map((dynamic json) => UserModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
